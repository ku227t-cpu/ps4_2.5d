import { NodeIO } from '@gltf-transform/core';
import { KHRMeshQuantization, EXTMeshoptCompression } from '@gltf-transform/extensions';
import { MeshoptDecoder, MeshoptSimplifier } from 'meshoptimizer';

await MeshoptDecoder.ready;
await MeshoptSimplifier.ready;
console.log('Simplifier methods:', Object.getOwnPropertyNames(MeshoptSimplifier));

const io = new NodeIO()
  .registerExtensions([KHRMeshQuantization, EXTMeshoptCompression])
  .registerDependencies({ 'meshopt.decoder': MeshoptDecoder });

const inPath = process.argv[2] || '../../tripo_cache/alys_h35_8k_rigged_meshopt.glb';
const outPath = process.argv[3] || '../../tripo_cache/alys_h35_8k_rigged_game.glb';
const targetTris = parseInt(process.argv[4] || '65000', 10);
const doc = await io.read(inPath);

for (const mesh of doc.getRoot().listMeshes()) {
  for (const prim of mesh.listPrimitives()) {
    for (const sem of prim.listSemantics()) {
      const acc = prim.getAttribute(sem);
      const count = acc.getCount();
      const elSize = acc.getElementSize();
      if (sem.startsWith('JOINTS_')) {
        const u16 = new Uint16Array(count * elSize);
        const tmp = new Array(elSize);
        for (let i = 0; i < count; i++) {
          acc.getElement(i, tmp);
          for (let k = 0; k < elSize; k++) u16[i * elSize + k] = tmp[k];
        }
        acc.setArray(u16);
        acc.setNormalized(false);
      } else if (acc.getComponentType() !== 5126) {
        const f32 = new Float32Array(count * elSize);
        const tmp = new Array(elSize);
        for (let i = 0; i < count; i++) {
          acc.getElement(i, tmp);
          for (let k = 0; k < elSize; k++) f32[i * elSize + k] = tmp[k];
        }
        acc.setArray(f32);
        acc.setNormalized(false);
      }
    }

    const posAcc = prim.getAttribute('POSITION');
    const posArr = posAcc.getArray();
    const vCount = posAcc.getCount();
    const uvAcc = prim.getAttribute('TEXCOORD_0');
    const uvArr = uvAcc.getArray();
    let idxAcc = prim.getIndices();
    const indices = new Uint32Array(idxAcc.getArray());
    console.log('Decoded raw Alys H3.5 Rigged: vCount=', vCount, 'tris=', indices.length / 3);

    let newIdx, err;
    if (typeof MeshoptSimplifier.simplifyWithAttributes === 'function') {
      // Attribute-aware simplification: protects 8K UV seams cleanly while allowing UV-border edge decimation too!
      [newIdx, err] = MeshoptSimplifier.simplifyWithAttributes(
        indices,
        posArr,
        3,
        uvArr,
        2,
        [2.5, 2.5],
        null,
        targetTris * 3,
        0.05
      );
      console.log('simplifyWithAttributes -> tris=', newIdx.length / 3, 'err=', err);
    } else {
      [newIdx, err] = MeshoptSimplifier.simplify(
        indices,
        posArr,
        3,
        targetTris * 3,
        0.04,
        ['LockBorder']
      );
      console.log('simplify(LockBorder) -> tris=', newIdx.length / 3, 'err=', err);
      if (newIdx.length / 3 > 140000) {
        // Fallback unlocked pass down to 75k tris if UV borders alone had >140k vertices
        [newIdx, err] = MeshoptSimplifier.simplify(
          newIdx,
          posArr,
          3,
          75000 * 3,
          0.02
        );
        console.log('simplify(stage2) -> tris=', newIdx.length / 3, 'err=', err);
      }
    }

    const used = new Int32Array(vCount).fill(-1);
    let newVCount = 0;
    const compactIdx = new Uint32Array(newIdx.length);
    for (let i = 0; i < newIdx.length; i++) {
      const oldV = newIdx[i];
      if (used[oldV] < 0) used[oldV] = newVCount++;
      compactIdx[i] = used[oldV];
    }

    for (const sem of prim.listSemantics()) {
      const acc = prim.getAttribute(sem);
      const oldArr = acc.getArray();
      const el = acc.getElementSize();
      const Ctor = sem.startsWith('JOINTS_') ? Uint16Array : Float32Array;
      const newArr = new Ctor(newVCount * el);
      for (let oldV = 0; oldV < vCount; oldV++) {
        const nv = used[oldV];
        if (nv >= 0) {
          for (let k = 0; k < el; k++) newArr[nv * el + k] = oldArr[oldV * el + k];
        }
      }
      acc.setArray(newArr);
    }
    idxAcc.setArray(compactIdx);
    console.log('Compacted Rigged Alys H3.5: verts=', newVCount, 'final tris=', compactIdx.length / 3);
  }
}

for (const ext of doc.getRoot().listExtensionsUsed()) {
  ext.dispose();
}
await io.write(outPath, doc);
console.log('Saved', outPath);
