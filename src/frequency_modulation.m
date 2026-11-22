classdef frequency_modulation < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                  matlab.ui.Figure
        Panel                     matlab.ui.container.Panel
        kfEditField               matlab.ui.control.NumericEditField
        kfEditFieldLabel          matlab.ui.control.Label
        fsEditField               matlab.ui.control.NumericEditField
        fsEditFieldLabel          matlab.ui.control.Label
        CyclesSlider              matlab.ui.control.Slider
        CyclesSliderLabel         matlab.ui.control.Label
        BackButton                matlab.ui.control.Button
        DemodulateButton          matlab.ui.control.Button
        ModulateButton            matlab.ui.control.Button
        AcEditField               matlab.ui.control.NumericEditField
        AcEditFieldLabel          matlab.ui.control.Label
        fcEditField               matlab.ui.control.NumericEditField
        fcEditFieldLabel          matlab.ui.control.Label
        fmEditField               matlab.ui.control.NumericEditField
        fmEditFieldLabel          matlab.ui.control.Label
        AmEditField               matlab.ui.control.NumericEditField
        AmEditFieldLabel          matlab.ui.control.Label
        FrequencyModulationLabel  matlab.ui.control.Label
        RequiredInformationLabel  matlab.ui.control.Label
        CarrierctAccos2fctLabel   matlab.ui.control.Label
        MessagemtAmcos2fmtLabel   matlab.ui.control.Label
        UIAxes_8                  matlab.ui.control.UIAxes
        UIAxes_6                  matlab.ui.control.UIAxes
        UIAxes                    matlab.ui.control.UIAxes
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: BackButton
        function BackButtonPushed(app, event)
            % Create a new instance of the second app
            angleInfoApp = angle_modulation_info;
    
            % Close the current app window
            delete(app.UIFigure);
    
            % Display the second app window
            angleInfoApp.UIFigure.Visible = 'on';
        end

        % Button pushed function: ModulateButton
        function ModulateButtonPushed(app, event)
            fs = app.fsEditField.Value;
            Am = app.AmEditField.Value;
            fm = app.fmEditField.Value;
            fc = app.fcEditField.Value;
            kf = app.kfEditField.Value;
            cyc = app.CyclesSlider.Value;
            t = 0:1/fs:10;
            m = Am*cos(2*pi*fm*t);
            uf = fmmod(m,fc,fs,kf);
            plot(app.UIAxes,t,m);axis(app.UIAxes,[0 cyc/fm -Am Am]);
            plot(app.UIAxes_6,t,m,t,uf);axis(app.UIAxes_6,[0 cyc/fm -Am Am]);

        end

        % Button pushed function: DemodulateButton
        function DemodulateButtonPushed(app, event)
            fs = app.fsEditField.Value;
            Am = app.AmEditField.Value;
            fm = app.fmEditField.Value;
            fc = app.fcEditField.Value;
            kf = app.kfEditField.Value;
            cyc = app.CyclesSlider.Value;
            t = -10:1/fs:10;
            m = Am*cos(2*pi*fm*t);
            uf = fmmod(m,fc,fs,kf);
            rf = fmdemod(uf,fc,fs,kf);
            plot(app.UIAxes_8,t,m,t,rf);axis(app.UIAxes_8,[0 cyc/fm -Am Am]);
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
            app.Panel.Position = [1 1 640 480];

            % Create UIAxes
            app.UIAxes = uiaxes(app.Panel);
            title(app.UIAxes, 'Message Time Domain')
            xlabel(app.UIAxes, 't')
            ylabel(app.UIAxes, 'm(t)')
            app.UIAxes.FontName = 'Times New Roman';
            app.UIAxes.XTickLabelRotation = 0;
            app.UIAxes.YTickLabelRotation = 0;
            app.UIAxes.ZTickLabelRotation = 0;
            app.UIAxes.FontSize = 10;
            app.UIAxes.Position = [270 310 355 133];

            % Create UIAxes_6
            app.UIAxes_6 = uiaxes(app.Panel);
            title(app.UIAxes_6, 'Modulated Signal')
            xlabel(app.UIAxes_6, 't')
            ylabel(app.UIAxes_6, 'u(t)')
            app.UIAxes_6.FontName = 'Times New Roman';
            app.UIAxes_6.XTickLabelRotation = 0;
            app.UIAxes_6.YTickLabelRotation = 0;
            app.UIAxes_6.ZTickLabelRotation = 0;
            app.UIAxes_6.FontSize = 10;
            app.UIAxes_6.Position = [270 151 355 144];

            % Create UIAxes_8
            app.UIAxes_8 = uiaxes(app.Panel);
            title(app.UIAxes_8, 'Demodulated Signal')
            xlabel(app.UIAxes_8, 't')
            ylabel(app.UIAxes_8, 'r(t)')
            app.UIAxes_8.FontName = 'Times New Roman';
            app.UIAxes_8.XTickLabelRotation = 0;
            app.UIAxes_8.YTickLabelRotation = 0;
            app.UIAxes_8.ZTickLabelRotation = 0;
            app.UIAxes_8.FontSize = 10;
            app.UIAxes_8.Position = [270 12 355 130];

            % Create MessagemtAmcos2fmtLabel
            app.MessagemtAmcos2fmtLabel = uilabel(app.Panel);
            app.MessagemtAmcos2fmtLabel.FontName = 'Times New Roman';
            app.MessagemtAmcos2fmtLabel.FontSize = 14;
            app.MessagemtAmcos2fmtLabel.FontWeight = 'bold';
            app.MessagemtAmcos2fmtLabel.Position = [21 390 205 22];
            app.MessagemtAmcos2fmtLabel.Text = 'Message: m(t) = Am.cos(2.π.fm.t)';

            % Create CarrierctAccos2fctLabel
            app.CarrierctAccos2fctLabel = uilabel(app.Panel);
            app.CarrierctAccos2fctLabel.FontName = 'Times New Roman';
            app.CarrierctAccos2fctLabel.FontSize = 14;
            app.CarrierctAccos2fctLabel.FontWeight = 'bold';
            app.CarrierctAccos2fctLabel.Position = [21 289 191 22];
            app.CarrierctAccos2fctLabel.Text = 'Carrier:   c(t) = Ac.cos(2.π.fc.t)';

            % Create RequiredInformationLabel
            app.RequiredInformationLabel = uilabel(app.Panel);
            app.RequiredInformationLabel.FontName = 'Times New Roman';
            app.RequiredInformationLabel.FontSize = 14;
            app.RequiredInformationLabel.FontWeight = 'bold';
            app.RequiredInformationLabel.Position = [27 180 146 22];
            app.RequiredInformationLabel.Text = 'Required Information: ';

            % Create FrequencyModulationLabel
            app.FrequencyModulationLabel = uilabel(app.Panel);
            app.FrequencyModulationLabel.BackgroundColor = [0 0 0];
            app.FrequencyModulationLabel.HorizontalAlignment = 'center';
            app.FrequencyModulationLabel.FontName = 'Times New Roman';
            app.FrequencyModulationLabel.FontSize = 20;
            app.FrequencyModulationLabel.FontWeight = 'bold';
            app.FrequencyModulationLabel.FontColor = [1 1 1];
            app.FrequencyModulationLabel.Position = [1 453 639 26];
            app.FrequencyModulationLabel.Text = 'Frequency Modulation';

            % Create AmEditFieldLabel
            app.AmEditFieldLabel = uilabel(app.Panel);
            app.AmEditFieldLabel.HorizontalAlignment = 'right';
            app.AmEditFieldLabel.FontName = 'Times New Roman';
            app.AmEditFieldLabel.FontSize = 14;
            app.AmEditFieldLabel.FontWeight = 'bold';
            app.AmEditFieldLabel.Position = [28 361 27 22];
            app.AmEditFieldLabel.Text = 'Am';

            % Create AmEditField
            app.AmEditField = uieditfield(app.Panel, 'numeric');
            app.AmEditField.ValueDisplayFormat = '%.0f';
            app.AmEditField.Position = [70 361 38 22];

            % Create fmEditFieldLabel
            app.fmEditFieldLabel = uilabel(app.Panel);
            app.fmEditFieldLabel.HorizontalAlignment = 'right';
            app.fmEditFieldLabel.FontName = 'Times New Roman';
            app.fmEditFieldLabel.FontSize = 14;
            app.fmEditFieldLabel.FontWeight = 'bold';
            app.fmEditFieldLabel.Position = [134 361 25 22];
            app.fmEditFieldLabel.Text = 'fm';

            % Create fmEditField
            app.fmEditField = uieditfield(app.Panel, 'numeric');
            app.fmEditField.ValueDisplayFormat = '%.0f';
            app.fmEditField.Position = [174 361 38 22];

            % Create fcEditFieldLabel
            app.fcEditFieldLabel = uilabel(app.Panel);
            app.fcEditFieldLabel.HorizontalAlignment = 'right';
            app.fcEditFieldLabel.FontName = 'Times New Roman';
            app.fcEditFieldLabel.FontSize = 14;
            app.fcEditFieldLabel.FontWeight = 'bold';
            app.fcEditFieldLabel.Position = [130 259 25 22];
            app.fcEditFieldLabel.Text = 'fc';

            % Create fcEditField
            app.fcEditField = uieditfield(app.Panel, 'numeric');
            app.fcEditField.ValueDisplayFormat = '%.0f';
            app.fcEditField.Position = [170 259 40 22];

            % Create AcEditFieldLabel
            app.AcEditFieldLabel = uilabel(app.Panel);
            app.AcEditFieldLabel.HorizontalAlignment = 'right';
            app.AcEditFieldLabel.FontName = 'Times New Roman';
            app.AcEditFieldLabel.FontSize = 14;
            app.AcEditFieldLabel.FontWeight = 'bold';
            app.AcEditFieldLabel.Position = [26 259 25 22];
            app.AcEditFieldLabel.Text = 'Ac';

            % Create AcEditField
            app.AcEditField = uieditfield(app.Panel, 'numeric');
            app.AcEditField.ValueDisplayFormat = '%.0f';
            app.AcEditField.Position = [66 259 40 22];

            % Create ModulateButton
            app.ModulateButton = uibutton(app.Panel, 'push');
            app.ModulateButton.ButtonPushedFcn = createCallbackFcn(app, @ModulateButtonPushed, true);
            app.ModulateButton.FontName = 'Times New Roman';
            app.ModulateButton.FontSize = 14;
            app.ModulateButton.FontWeight = 'bold';
            app.ModulateButton.Position = [10 43 100 24];
            app.ModulateButton.Text = 'Modulate';

            % Create DemodulateButton
            app.DemodulateButton = uibutton(app.Panel, 'push');
            app.DemodulateButton.ButtonPushedFcn = createCallbackFcn(app, @DemodulateButtonPushed, true);
            app.DemodulateButton.FontName = 'Times New Roman';
            app.DemodulateButton.FontSize = 14;
            app.DemodulateButton.FontWeight = 'bold';
            app.DemodulateButton.Position = [115 43 100 24];
            app.DemodulateButton.Text = 'Demodulate';

            % Create BackButton
            app.BackButton = uibutton(app.Panel, 'push');
            app.BackButton.ButtonPushedFcn = createCallbackFcn(app, @BackButtonPushed, true);
            app.BackButton.FontName = 'Times New Roman';
            app.BackButton.FontSize = 14;
            app.BackButton.FontWeight = 'bold';
            app.BackButton.Position = [10 12 205 24];
            app.BackButton.Text = 'Back';

            % Create CyclesSliderLabel
            app.CyclesSliderLabel = uilabel(app.Panel);
            app.CyclesSliderLabel.HorizontalAlignment = 'right';
            app.CyclesSliderLabel.FontName = 'Times New Roman';
            app.CyclesSliderLabel.FontSize = 14;
            app.CyclesSliderLabel.FontWeight = 'bold';
            app.CyclesSliderLabel.Position = [15 99 42 22];
            app.CyclesSliderLabel.Text = 'Cycles';

            % Create CyclesSlider
            app.CyclesSlider = uislider(app.Panel);
            app.CyclesSlider.Limits = [1 20];
            app.CyclesSlider.Position = [80 108 126 3];
            app.CyclesSlider.Value = 1;

            % Create fsEditFieldLabel
            app.fsEditFieldLabel = uilabel(app.Panel);
            app.fsEditFieldLabel.HorizontalAlignment = 'right';
            app.fsEditFieldLabel.FontName = 'Times New Roman';
            app.fsEditFieldLabel.FontSize = 14;
            app.fsEditFieldLabel.FontWeight = 'bold';
            app.fsEditFieldLabel.Position = [26 151 25 22];
            app.fsEditFieldLabel.Text = 'fs';

            % Create fsEditField
            app.fsEditField = uieditfield(app.Panel, 'numeric');
            app.fsEditField.ValueDisplayFormat = '%.0f';
            app.fsEditField.Position = [66 151 40 22];

            % Create kfEditFieldLabel
            app.kfEditFieldLabel = uilabel(app.Panel);
            app.kfEditFieldLabel.HorizontalAlignment = 'right';
            app.kfEditFieldLabel.FontName = 'Times New Roman';
            app.kfEditFieldLabel.FontSize = 14;
            app.kfEditFieldLabel.FontWeight = 'bold';
            app.kfEditFieldLabel.Position = [132 151 25 22];
            app.kfEditFieldLabel.Text = 'kf';

            % Create kfEditField
            app.kfEditField = uieditfield(app.Panel, 'numeric');
            app.kfEditField.ValueDisplayFormat = '%.0f';
            app.kfEditField.Position = [172 151 40 22];

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = frequency_modulation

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