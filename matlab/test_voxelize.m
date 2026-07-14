model = createpde('structural','static-solid');
importGeometry(model, 'Control_arm.stp');

% Generate mesh automatically
disp('Generating mesh...');
mesh = generateMesh(model); 
nodes = mesh.Nodes;

% Get bounding box
min_b = min(nodes, [], 2);
max_b = max(nodes, [], 2);
disp(['Bounding Box: X[', num2str(min_b(1)), ', ', num2str(max_b(1)), ...
      '] Y[', num2str(min_b(2)), ', ', num2str(max_b(2)), ...
      '] Z[', num2str(min_b(3)), ', ', num2str(max_b(3)), ']']);

% Voxel resolution
nelx = 40;
nely = round(nelx * (max_b(2) - min_b(2)) / (max_b(1) - min_b(1)));
nelz = round(nelx * (max_b(3) - min_b(3)) / (max_b(1) - min_b(1)));

% Create grid
x = linspace(min_b(1), max_b(1), nelx);
y = linspace(min_b(2), max_b(2), nely);
z = linspace(min_b(3), max_b(3), nelz);

[X, Y, Z] = meshgrid(x, y, z);

disp(['Voxelizing ', num2str(nelx*nely*nelz), ' elements using alphaShape...']);
% Create alphaShape from surface nodes to find inside points
shp = alphaShape(nodes(1,:)', nodes(2,:)', nodes(3,:)');
isInside = inShape(shp, X(:), Y(:), Z(:));

voxel_grid = reshape(isInside, [nely, nelx, nelz]);

% Plot the voxelized domain so the user can inspect it
figure('Name', 'Voxelized Control Arm Design Domain');
p = patch(isosurface(X, Y, Z, voxel_grid, 0.5));
p.FaceColor = 'red';
p.EdgeColor = 'none';
daspect([1 1 1]);
view(3); 
camlight; 
lighting gouraud;
xlabel('X'); ylabel('Y'); zlabel('Z');
title('Voxelized Geometry - Use this to find Load/Support Coordinates');
grid on;

save('voxel_test.mat', 'voxel_grid', 'X', 'Y', 'Z', 'min_b', 'max_b');
disp(['Voxelization complete. Active elements: ', num2str(sum(isInside))]);
