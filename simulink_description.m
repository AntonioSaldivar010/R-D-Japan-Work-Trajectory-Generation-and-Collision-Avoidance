% MATLAB was used to create and configure the Simulink model.
% This script generates a minimal Simulink (.slx) file containing a model
% annotation that documents the use of Simulink in the CELLDAS repository.
% The generated model is a documentation placeholder; it contains no
% simulation blocks or executable control logic.

modelName = 'CELLDAS_Simulink_Description';

% Create a new model.
new_system(modelName);

% Add a model annotation.
 Simulink.Annotation(modelName, ...
    ['Simulink was used as the graphical simulation environment for this project. ' ...
     'This model is included to document the use of Simulink in the CELLDAS repository.']);

% Save the model as an SLX file in the current working directory.
save_system(modelName, [modelName '.slx']);

% Close the model.
close_system(modelName);
