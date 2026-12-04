program project1;

{$mode objfpc}{$H+}

uses
  types,
  fp_manifoldc;

type
  TRGBColor = record
    r, g, b: single;
  end;
  PRGBColor = ^TRGBColor;

  procedure SetColorCallback(new_prop: PDouble; position: TManifoldVec3; old_prop: PDouble; ctx: Pointer); cdecl;
  var
    col: PRGBColor;
  begin
    col := PRGBColor(ctx);
    new_prop[0] := col^.r;
    new_prop[1] := col^.g;
    new_prop[2] := col^.b;
  end;

  procedure main;
  var
    m_size: Tsize_t;
    cube_raw_mem, hole_raw_mem: Pointer;
    cube_mem, holeX_mem, diff1_mem, mesh_mem: Pointer;
    cube_raw, hole_raw: PManifoldManifold;
    cube, hole, final_res: PManifoldManifold;
    mesh: PManifoldMeshGL;
    n_verts, n_tris, n_props: longint;
    verts_data: PSingle;
    tris_data: Puint32_t;
    x, y, z, r, g, b: single;
    i: integer;
    va, vb, vc: Tuint32_t;
    blueColor, redColor: TRGBColor;
  begin
    m_size := manifold_manifold_size;

    cube_raw_mem := GetMem(m_size);
    hole_raw_mem := GetMem(m_size);
    cube_mem := GetMem(m_size);
    holeX_mem := GetMem(m_size);
    diff1_mem := GetMem(m_size);
    mesh_mem := GetMem(manifold_meshgl_size);

    cube_raw := manifold_cube(cube_raw_mem, 10.0, 10.0, 10.0, 1);
    hole_raw := manifold_cube(hole_raw_mem, 20.0, 4.0, 4.0, 1);

    blueColor.r := 0.0;
    blueColor.g := 0.0;
    blueColor.b := 1.0;
    redColor.r := 1.0;
    redColor.g := 0.0;
    redColor.b := 0.0;

    cube := manifold_set_properties(cube_mem, cube_raw, 3, @SetColorCallback, @blueColor);
    hole := manifold_set_properties(holeX_mem, hole_raw, 3, @SetColorCallback, @redColor);

    final_res := manifold_difference(diff1_mem, cube, hole);

    mesh := manifold_get_meshgl(mesh_mem, final_res);

    n_verts := manifold_meshgl_num_vert(mesh);
    n_tris := manifold_meshgl_num_tri(mesh);
    n_props := manifold_meshgl_num_prop(mesh);

    WriteLn('--- MANIFOLD CSG ERGEBNIS ---');
    WriteLn('n_verts: ', n_verts);
    WriteLn('n_tris:  ', n_tris);
    WriteLn('n_props: ', n_props);

    verts_data := GetMem(n_verts * n_props * sizeof(single));
    tris_data := GetMem(n_tris * 3 * sizeof(Tuint32_t));

    manifold_meshgl_vert_properties(verts_data, mesh);
    manifold_meshgl_tri_verts(tris_data, mesh);

    WriteLn(#10'Liste aller Eckpunkte (X / Y / Z  |  R / G / B):');
    for i := 0 to n_verts - 1 do begin
      x := verts_data[i * n_props + 0];
      y := verts_data[i * n_props + 1];
      z := verts_data[i * n_props + 2];
      r := verts_data[i * n_props + 3];
      g := verts_data[i * n_props + 4];
      b := verts_data[i * n_props + 5];
      WriteLn(i: 3, '  ', x: 5: 2, ' / ', y: 5: 2, ' / ', z: 5: 2,
        '  |  RGB: ', r: 3: 1, ' / ', g: 3: 1, ' / ', b: 3: 1);
    end;

    WriteLn(#10'Liste aller Dreiecke (Indices):');
    for i := 0 to n_tris - 1 do begin
      va := tris_data[i * 3 + 0];
      vb := tris_data[i * 3 + 1];
      vc := tris_data[i * 3 + 2];
      WriteLn(i: 3, '  ', va: 2, ' / ', vb: 2, ' / ', vc: 2);
    end;

    manifold_destruct_manifold(cube_raw);
    manifold_destruct_manifold(hole_raw);
    manifold_destruct_manifold(cube);
    manifold_destruct_manifold(hole);
    manifold_destruct_manifold(final_res);
    manifold_destruct_meshgl(mesh);

    Freemem(verts_data);
    Freemem(tris_data);
    Freemem(cube_raw_mem);
    Freemem(hole_raw_mem);
    Freemem(cube_mem);
    Freemem(holeX_mem);
    Freemem(diff1_mem);
    Freemem(mesh_mem);
  end;

begin
  main;
end.
