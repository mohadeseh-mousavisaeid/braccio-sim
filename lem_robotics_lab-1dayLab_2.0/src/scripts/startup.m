load_sl_glibc_patch
% Get the full path of the current file
fullFilePath = mfilename('fullpath');
% Split the full path into path, name, and extension
[pathstr, name, ext] = fileparts(fullFilePath);
path_from_top = [filesep filesep '..' filesep '..' filesep 'braccio_description' filesep 'urdf' filesep 'braccio.urdf'];
urdfFilePath = pathstr+string(path_from_top);
% smimport(urdfFilePath);
braccio = importrobot(urdfFilePath, "DataFormat", "column");
braccio.Gravity = [0 0 -9.80665];
collisionObj = collisionCylinder(0.05,0.25)
for i=1:braccio.NumBodies
    braccio.Bodies{i}.Mass = 1;
    % [Ixx Iyy Izz Iyz Ixz Ixy]
    braccio.Bodies{i}.Inertia = [1 1 1 0 0 0];
    addCollision(braccio.Bodies{i}, collisionObj)
    % if braccio.Bodies{i}.Joint.Type ~= "fixed"
    %     braccio.Bodies{i}.Joint.PositionLimits = [-inf, inf];
    % end
end
braccio_body = copy(braccio);
removeBody(braccio_body,"gripper_base");
q0_gripper = braccio.homeConfiguration;
q0_gripper(4) = pi/2
% q0_gripper = [q0_gripper; 0];
q0_body = braccio_body.homeConfiguration;
q_rand = braccio_body.randomConfiguration;

% Define the toolbox name
toolboxName = 'Robotics Toolbox for MATLAB';

% Check if the toolbox is installed
installedToolboxes = matlab.addons.toolbox.installedToolboxes();
isInstalled = any(strcmp(toolboxName, {installedToolboxes.Name}));

if isInstalled
    disp('Robotics Toolbox for MATLAB is already installed.');
else
    disp('Robotics Toolbox for MATLAB is not installed. Installing now...');
    
    % Specify the path to the .mltbx file
    toolboxFile = 'additional_resources/RTB.mltbx';
    
    try
        % Install the toolbox
        matlab.addons.install(toolboxFile);
        disp('Robotics Toolbox for MATLAB has been successfully installed.');
    catch ME
        % If there's an error during installation, display the error message
        disp('Error occurred during installation:');
        disp(ME.message);
    end
    
    % Verify installation
    installedToolboxes = matlab.addons.toolbox.installedToolboxes();
    isInstalled = any(strcmp(toolboxName, {installedToolboxes.Name}));
    
    if isInstalled
        disp('Installation verified: Robotics Toolbox for MATLAB is now installed.');
    else
        disp('Installation could not be verified. Please check manually.');
    end
end