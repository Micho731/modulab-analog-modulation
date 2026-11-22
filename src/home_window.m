classdef home_window < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                      matlab.ui.Figure
        Panel                         matlab.ui.container.Panel
        Image2                        matlab.ui.control.Image
        Image                         matlab.ui.control.Image
        AngleModulationButton         matlab.ui.control.Button
        AmplitudeModulationButton     matlab.ui.control.Button
        SelectatypetouncovermoreaboutitLabel  matlab.ui.control.Label
        TextArea                      matlab.ui.control.TextArea
        SpareLabel00000000000000000A  matlab.ui.control.Label
        SpareLabel00000000000000000000000000B  matlab.ui.control.Label
        CreatedbyMichelSalameLabel    matlab.ui.control.Label
        ModuLabAnalogModulationAppLabel  matlab.ui.control.Label
        Label_4                       matlab.ui.control.Label
        Label_3                       matlab.ui.control.Label
        Label_2                       matlab.ui.control.Label
        Label                         matlab.ui.control.Label
    end



    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: AmplitudeModulationButton
        function AmplitudeModulationButtonPushed(app, event)
          
            % Create a new instance of the second app
            amplitudeInfoApp = amplitude_modulation_info;
    
            % Close the current app window
            delete(app.UIFigure);
    
            % Display the second app window
            amplitudeInfoApp.UIFigure.Visible = 'on';
        end

        % Button pushed function: AngleModulationButton
        function AngleModulationButtonPushed(app, event)
            % Create a new instance of the second app
            angleInfoApp = angle_modulation_info;
    
            % Close the current app window
            delete(app.UIFigure);
    
            % Display the second app window
            angleInfoApp.UIFigure.Visible = 'on';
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

            % Create Panel
            app.Panel = uipanel(app.UIFigure);
            app.Panel.BackgroundColor = [1 1 1];
            app.Panel.FontName = 'Times New Roman';
            app.Panel.Position = [1 1 640 480];

            % Create Label
            app.Label = uilabel(app.Panel);
            app.Label.BackgroundColor = [0.102 0.1098 0.1255];
            app.Label.HorizontalAlignment = 'center';
            app.Label.FontName = 'Times New Roman';
            app.Label.FontSize = 20;
            app.Label.FontColor = [1 1 1];
            app.Label.Position = [1 0 13 479];
            app.Label.Text = '';

            % Create Label_2
            app.Label_2 = uilabel(app.Panel);
            app.Label_2.BackgroundColor = [0.102 0.1098 0.1255];
            app.Label_2.HorizontalAlignment = 'center';
            app.Label_2.FontName = 'Times New Roman';
            app.Label_2.FontSize = 20;
            app.Label_2.FontColor = [1 1 1];
            app.Label_2.Position = [626 0 13 479];
            app.Label_2.Text = '';

            % Create Label_3
            app.Label_3 = uilabel(app.Panel);
            app.Label_3.BackgroundColor = [0.102 0.1098 0.1255];
            app.Label_3.HorizontalAlignment = 'center';
            app.Label_3.FontName = 'Times New Roman';
            app.Label_3.FontSize = 20;
            app.Label_3.FontColor = [1 1 1];
            app.Label_3.Position = [13 466 614 13];
            app.Label_3.Text = '';

            % Create Label_4
            app.Label_4 = uilabel(app.Panel);
            app.Label_4.BackgroundColor = [0.102 0.1098 0.1255];
            app.Label_4.HorizontalAlignment = 'center';
            app.Label_4.FontName = 'Times New Roman';
            app.Label_4.FontSize = 20;
            app.Label_4.FontColor = [1 1 1];
            app.Label_4.Position = [13 0 614 14];
            app.Label_4.Text = '';

            % Create ModuLabAnalogModulationAppLabel
            app.ModuLabAnalogModulationAppLabel = uilabel(app.Panel);
            app.ModuLabAnalogModulationAppLabel.FontName = 'Times New Roman';
            app.ModuLabAnalogModulationAppLabel.FontSize = 22;
            app.ModuLabAnalogModulationAppLabel.FontWeight = 'bold';
            app.ModuLabAnalogModulationAppLabel.Position = [147 395 346 28];
            app.ModuLabAnalogModulationAppLabel.Text = 'ModuLab: Analog Modulation App';

            % Create CreatedbyMichelSalameLabel
            app.CreatedbyMichelSalameLabel = uilabel(app.Panel);
            app.CreatedbyMichelSalameLabel.FontName = 'Times New Roman';
            app.CreatedbyMichelSalameLabel.FontSize = 14;
            app.CreatedbyMichelSalameLabel.FontWeight = 'bold';
            app.CreatedbyMichelSalameLabel.Position = [42 308 168 22];
            app.CreatedbyMichelSalameLabel.Text = 'Created by: Michel Salame';

            % Create SpareLabel00000000000000000000000000B
            app.SpareLabel00000000000000000000000000B = uilabel(app.Panel);
            app.SpareLabel00000000000000000000000000B.FontName = 'Times New Roman';
            app.SpareLabel00000000000000000000000000B.FontSize = 14;
            app.SpareLabel00000000000000000000000000B.FontWeight = 'bold';
            app.SpareLabel00000000000000000000000000B.Position = [185 352 270 22];
            app.SpareLabel00000000000000000000000000B.Text = '                                      ';

            % Create SpareLabel00000000000000000A
            app.SpareLabel00000000000000000A = uilabel(app.Panel);
            app.SpareLabel00000000000000000A.FontName = 'Times New Roman';
            app.SpareLabel00000000000000000A.FontSize = 14;
            app.SpareLabel00000000000000000A.FontWeight = 'bold';
            app.SpareLabel00000000000000000A.Position = [391 308 186 22];
            app.SpareLabel00000000000000000A.Text = '                            ';

            % Create TextArea
            app.TextArea = uitextarea(app.Panel);
            app.TextArea.HorizontalAlignment = 'center';
            app.TextArea.FontName = 'Times New Roman';
            app.TextArea.FontSize = 14;
            app.TextArea.FontWeight = 'bold';
            app.TextArea.Position = [96 152 448 128];
            app.TextArea.Value = {'Welcome to ModuLab, your portal to analog modulation—a process of adjusting a carrier signal''s properties to synchronize with an information signal, facilitating data transmission.'; ''; 'In analog modulation, two types, Amplitude Modulation and Angle Modulation. This variety arises from the need to adjust signals differently to meet diverse communication requirements.'};

            % Create SelectatypetouncovermoreaboutitLabel
            app.SelectatypetouncovermoreaboutitLabel = uilabel(app.Panel);
            app.SelectatypetouncovermoreaboutitLabel.HorizontalAlignment = 'center';
            app.SelectatypetouncovermoreaboutitLabel.FontName = 'Times New Roman';
            app.SelectatypetouncovermoreaboutitLabel.FontSize = 14;
            app.SelectatypetouncovermoreaboutitLabel.FontWeight = 'bold';
            app.SelectatypetouncovermoreaboutitLabel.Position = [142 104 356 22];
            app.SelectatypetouncovermoreaboutitLabel.Text = 'Select a type to uncover more about it:';

            % Create AmplitudeModulationButton
            app.AmplitudeModulationButton = uibutton(app.Panel, 'push');
            app.AmplitudeModulationButton.ButtonPushedFcn = createCallbackFcn(app, @AmplitudeModulationButtonPushed, true);
            app.AmplitudeModulationButton.FontName = 'Times New Roman';
            app.AmplitudeModulationButton.FontSize = 14;
            app.AmplitudeModulationButton.FontWeight = 'bold';
            app.AmplitudeModulationButton.Position = [138 62 153 24];
            app.AmplitudeModulationButton.Text = 'Amplitude Modulation';

            % Create AngleModulationButton
            app.AngleModulationButton = uibutton(app.Panel, 'push');
            app.AngleModulationButton.ButtonPushedFcn = createCallbackFcn(app, @AngleModulationButtonPushed, true);
            app.AngleModulationButton.FontName = 'Times New Roman';
            app.AngleModulationButton.FontSize = 14;
            app.AngleModulationButton.FontWeight = 'bold';
            app.AngleModulationButton.Position = [377 62 124 24];
            app.AngleModulationButton.Text = 'Angle Modulation';

            % Create Image
            app.Image = uiimage(app.Panel);
            app.Image.Position = [15 394 82 66];
            app.Image.ImageSource = 'AUST_logo.jpg';

            % Create Image2
            app.Image2 = uiimage(app.Panel);
            app.Image2.Position = [530 388 97 78];
            app.Image2.ImageSource = 'Faculty Logo.jpg';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = home_window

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