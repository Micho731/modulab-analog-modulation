classdef angle_modulation_info < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                    matlab.ui.Figure
        TextArea_4                  matlab.ui.control.TextArea
        FrequencyModulationFMLabel  matlab.ui.control.Label
        Image                       matlab.ui.control.Image
        BackButton                  matlab.ui.control.Button
        PMButton                    matlab.ui.control.Button
        FMButton                    matlab.ui.control.Button
        PhaseModulationPMLabel      matlab.ui.control.Label
        TextArea_3                  matlab.ui.control.TextArea
        TextArea                    matlab.ui.control.TextArea
        AngleModulationLabel_2      matlab.ui.control.Label
        Label_3                     matlab.ui.control.Label
        Label_2                     matlab.ui.control.Label
        Label                       matlab.ui.control.Label
        AngleModulationLabel        matlab.ui.control.Label
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: FMButton
        function FMButtonPushed(app, event)
            % Create a new instance of the second app
            frequencyApp = frequency_modulation;
    
            % Close the current app window
            delete(app.UIFigure);
    
            % Display the second app window
            frequencyApp.UIFigure.Visible = 'on';
        end

        % Button pushed function: PMButton
        function PMButtonPushed(app, event)
            % Create a new instance of the second app
            phaseApp = phase_modulation;
    
            % Close the current app window
            delete(app.UIFigure);
    
            % Display the second app window
            phaseApp.UIFigure.Visible = 'on';
        end

        % Button pushed function: BackButton
        function BackButtonPushed(app, event)
            % Create a new instance of the second app
            homeApp = home_window;
    
            % Close the current app window
            delete(app.UIFigure);
    
            % Display the second app window
            homeApp.UIFigure.Visible = 'on';
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 100 640 480];
            app.UIFigure.Name = 'UI Figure';

            % Create AngleModulationLabel
            app.AngleModulationLabel = uilabel(app.UIFigure);
            app.AngleModulationLabel.BackgroundColor = [0 0 0];
            app.AngleModulationLabel.HorizontalAlignment = 'center';
            app.AngleModulationLabel.FontName = 'Times New Roman';
            app.AngleModulationLabel.FontSize = 20;
            app.AngleModulationLabel.FontWeight = 'bold';
            app.AngleModulationLabel.FontColor = [1 1 1];
            app.AngleModulationLabel.Position = [2 455 639 26];
            app.AngleModulationLabel.Text = 'Angle Modulation';

            % Create Label
            app.Label = uilabel(app.UIFigure);
            app.Label.BackgroundColor = [0 0 0];
            app.Label.HorizontalAlignment = 'center';
            app.Label.FontName = 'Times New Roman';
            app.Label.FontSize = 20;
            app.Label.FontWeight = 'bold';
            app.Label.FontColor = [1 1 1];
            app.Label.Position = [2 1 26 455];
            app.Label.Text = '';

            % Create Label_2
            app.Label_2 = uilabel(app.UIFigure);
            app.Label_2.BackgroundColor = [0 0 0];
            app.Label_2.HorizontalAlignment = 'center';
            app.Label_2.FontName = 'Times New Roman';
            app.Label_2.FontSize = 20;
            app.Label_2.FontWeight = 'bold';
            app.Label_2.FontColor = [1 1 1];
            app.Label_2.Position = [27 1 589 21];
            app.Label_2.Text = '';

            % Create Label_3
            app.Label_3 = uilabel(app.UIFigure);
            app.Label_3.BackgroundColor = [0 0 0];
            app.Label_3.HorizontalAlignment = 'center';
            app.Label_3.FontName = 'Times New Roman';
            app.Label_3.FontSize = 20;
            app.Label_3.FontWeight = 'bold';
            app.Label_3.FontColor = [1 1 1];
            app.Label_3.Position = [615 1 26 455];
            app.Label_3.Text = '';

            % Create AngleModulationLabel_2
            app.AngleModulationLabel_2 = uilabel(app.UIFigure);
            app.AngleModulationLabel_2.FontName = 'Times New Roman';
            app.AngleModulationLabel_2.FontSize = 14;
            app.AngleModulationLabel_2.FontWeight = 'bold';
            app.AngleModulationLabel_2.Position = [54 411 118 22];
            app.AngleModulationLabel_2.Text = 'Angle Modulation ';

            % Create TextArea
            app.TextArea = uitextarea(app.UIFigure);
            app.TextArea.FontName = 'Times New Roman';
            app.TextArea.FontWeight = 'bold';
            app.TextArea.Position = [54 330 283 69];
            app.TextArea.Value = {'Angle modulation is a communication technique where information is encoded by varying the phase or frequency of a carrier signal, while maintaining a constant amplitude. '};

            % Create TextArea_3
            app.TextArea_3 = uitextarea(app.UIFigure);
            app.TextArea_3.FontName = 'Times New Roman';
            app.TextArea_3.FontWeight = 'bold';
            app.TextArea_3.Position = [54 206 283 69];
            app.TextArea_3.Value = {'Phase Modulation (PM) is a type of angle modulation in which changes in the phase of the carrier signal correspond to variations in the amplitude of the modulating signal.'};

            % Create PhaseModulationPMLabel
            app.PhaseModulationPMLabel = uilabel(app.UIFigure);
            app.PhaseModulationPMLabel.FontName = 'Times New Roman';
            app.PhaseModulationPMLabel.FontSize = 14;
            app.PhaseModulationPMLabel.FontWeight = 'bold';
            app.PhaseModulationPMLabel.Position = [54 287 149 22];
            app.PhaseModulationPMLabel.Text = 'Phase Modulation (PM)';

            % Create FMButton
            app.FMButton = uibutton(app.UIFigure, 'push');
            app.FMButton.ButtonPushedFcn = createCallbackFcn(app, @FMButtonPushed, true);
            app.FMButton.FontName = 'Times New Roman';
            app.FMButton.FontSize = 14;
            app.FMButton.FontWeight = 'bold';
            app.FMButton.Position = [367 33 100 24];
            app.FMButton.Text = 'FM';

            % Create PMButton
            app.PMButton = uibutton(app.UIFigure, 'push');
            app.PMButton.ButtonPushedFcn = createCallbackFcn(app, @PMButtonPushed, true);
            app.PMButton.FontName = 'Times New Roman';
            app.PMButton.FontSize = 14;
            app.PMButton.FontWeight = 'bold';
            app.PMButton.Position = [500 33 100 24];
            app.PMButton.Text = 'PM';

            % Create BackButton
            app.BackButton = uibutton(app.UIFigure, 'push');
            app.BackButton.ButtonPushedFcn = createCallbackFcn(app, @BackButtonPushed, true);
            app.BackButton.FontName = 'Times New Roman';
            app.BackButton.FontSize = 14;
            app.BackButton.FontWeight = 'bold';
            app.BackButton.Position = [54 33 283 24];
            app.BackButton.Text = 'Back';

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.ScaleMethod = 'stretch';
            app.Image.Position = [351 78 249 355];
            app.Image.ImageSource = 'angle_modulation.gif';

            % Create FrequencyModulationFMLabel
            app.FrequencyModulationFMLabel = uilabel(app.UIFigure);
            app.FrequencyModulationFMLabel.FontName = 'Times New Roman';
            app.FrequencyModulationFMLabel.FontSize = 14;
            app.FrequencyModulationFMLabel.FontWeight = 'bold';
            app.FrequencyModulationFMLabel.Position = [54 158 177 22];
            app.FrequencyModulationFMLabel.Text = 'Frequency Modulation (FM)';

            % Create TextArea_4
            app.TextArea_4 = uitextarea(app.UIFigure);
            app.TextArea_4.FontName = 'Times New Roman';
            app.TextArea_4.FontWeight = 'bold';
            app.TextArea_4.Position = [54 77 283 69];
            app.TextArea_4.Value = {'Frequency Modulation (FM) is a form of angle modulation where the frequency of the carrier signal changes proportionally to the instantaneous amplitude of the modulating signal.'};

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = angle_modulation_info

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end