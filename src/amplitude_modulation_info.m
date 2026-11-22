classdef amplitude_modulation_info < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                    matlab.ui.Figure
        Image5                      matlab.ui.control.Image
        Image4                      matlab.ui.control.Image
        Image2                      matlab.ui.control.Image
        Image                       matlab.ui.control.Image
        BackButton                  matlab.ui.control.Button
        PressHeretoSimulateeachTypeButton  matlab.ui.control.Button
        SingleSidebandSSBLabel      matlab.ui.control.Label
        TextArea_4                  matlab.ui.control.TextArea
        DoubleSidebandLargeCarrierDSBLCLabel  matlab.ui.control.Label
        TextArea_3                  matlab.ui.control.TextArea
        DoubleSidebandSuppressedCarrierDSBSCLabel  matlab.ui.control.Label
        TextArea_2                  matlab.ui.control.TextArea
        TextArea                    matlab.ui.control.TextArea
        AmplitudeModulationAMLabel  matlab.ui.control.Label
        Label_3                     matlab.ui.control.Label
        Label_2                     matlab.ui.control.Label
        Label                       matlab.ui.control.Label
        AmplitudeModulationLabel    matlab.ui.control.Label
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: PressHeretoSimulateeachTypeButton
        function PressHeretoSimulateeachTypeButtonPushed(app, event)
            % Create a new instance of the second app
            amplitudeApp = amplitude_modulation;
    
            % Close the current app window
            delete(app.UIFigure);
    
            % Display the second app window
            amplitudeApp.UIFigure.Visible = 'on';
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

            % Create AmplitudeModulationLabel
            app.AmplitudeModulationLabel = uilabel(app.UIFigure);
            app.AmplitudeModulationLabel.BackgroundColor = [0 0 0];
            app.AmplitudeModulationLabel.HorizontalAlignment = 'center';
            app.AmplitudeModulationLabel.FontName = 'Times New Roman';
            app.AmplitudeModulationLabel.FontSize = 20;
            app.AmplitudeModulationLabel.FontWeight = 'bold';
            app.AmplitudeModulationLabel.FontColor = [1 1 1];
            app.AmplitudeModulationLabel.Position = [2 455 639 26];
            app.AmplitudeModulationLabel.Text = 'Amplitude Modulation';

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
            app.Label_2.Position = [615 1 26 455];
            app.Label_2.Text = '';

            % Create Label_3
            app.Label_3 = uilabel(app.UIFigure);
            app.Label_3.BackgroundColor = [0 0 0];
            app.Label_3.HorizontalAlignment = 'center';
            app.Label_3.FontName = 'Times New Roman';
            app.Label_3.FontSize = 20;
            app.Label_3.FontWeight = 'bold';
            app.Label_3.FontColor = [1 1 1];
            app.Label_3.Position = [27 1 589 21];
            app.Label_3.Text = '';

            % Create AmplitudeModulationAMLabel
            app.AmplitudeModulationAMLabel = uilabel(app.UIFigure);
            app.AmplitudeModulationAMLabel.FontName = 'Times New Roman';
            app.AmplitudeModulationAMLabel.FontSize = 14;
            app.AmplitudeModulationAMLabel.FontWeight = 'bold';
            app.AmplitudeModulationAMLabel.Position = [45 426 182 22];
            app.AmplitudeModulationAMLabel.Text = 'Amplitude Modulation (AM) ';

            % Create TextArea
            app.TextArea = uitextarea(app.UIFigure);
            app.TextArea.FontName = 'Times New Roman';
            app.TextArea.FontWeight = 'bold';
            app.TextArea.Position = [45 358 283 69];
            app.TextArea.Value = {'AM is a modulation technique in which the amplitude of the carrier signal is varied in proportion to the instantaneous amplitude of the message signal. '};

            % Create TextArea_2
            app.TextArea_2 = uitextarea(app.UIFigure);
            app.TextArea_2.FontName = 'Times New Roman';
            app.TextArea_2.FontWeight = 'bold';
            app.TextArea_2.Position = [45 259 283 73];
            app.TextArea_2.Value = {'DSB-SC is a type of amplitude modulation where both the upper and lower sidebands of the carrier signal are transmitted, but the carrier itself is suppressed to save power and bandwidth.'};

            % Create DoubleSidebandSuppressedCarrierDSBSCLabel
            app.DoubleSidebandSuppressedCarrierDSBSCLabel = uilabel(app.UIFigure);
            app.DoubleSidebandSuppressedCarrierDSBSCLabel.FontName = 'Times New Roman';
            app.DoubleSidebandSuppressedCarrierDSBSCLabel.FontSize = 14;
            app.DoubleSidebandSuppressedCarrierDSBSCLabel.FontWeight = 'bold';
            app.DoubleSidebandSuppressedCarrierDSBSCLabel.Position = [45 331 297 22];
            app.DoubleSidebandSuppressedCarrierDSBSCLabel.Text = 'Double Sideband-Suppressed Carrier(DSB-SC) ';

            % Create TextArea_3
            app.TextArea_3 = uitextarea(app.UIFigure);
            app.TextArea_3.FontName = 'Times New Roman';
            app.TextArea_3.FontWeight = 'bold';
            app.TextArea_3.Position = [45 156 283 81];
            app.TextArea_3.Value = {'DSB-LC refers to a type of amplitude modulation where both sidebands and the carrier signal are transmitted. It is the conventional form of amplitude modulation, unlike DSB-SC where the carrier is suppressed.'};

            % Create DoubleSidebandLargeCarrierDSBLCLabel
            app.DoubleSidebandLargeCarrierDSBLCLabel = uilabel(app.UIFigure);
            app.DoubleSidebandLargeCarrierDSBLCLabel.FontName = 'Times New Roman';
            app.DoubleSidebandLargeCarrierDSBLCLabel.FontSize = 14;
            app.DoubleSidebandLargeCarrierDSBLCLabel.FontWeight = 'bold';
            app.DoubleSidebandLargeCarrierDSBLCLabel.Position = [45 236 265 22];
            app.DoubleSidebandLargeCarrierDSBLCLabel.Text = 'Double Sideband-Large Carrier(DSB-LC) ';

            % Create TextArea_4
            app.TextArea_4 = uitextarea(app.UIFigure);
            app.TextArea_4.FontName = 'Times New Roman';
            app.TextArea_4.FontWeight = 'bold';
            app.TextArea_4.Position = [45 59 283 68];
            app.TextArea_4.Value = {'Single Sideband (SSB) modulation transmits either the Upper Sideband (USSB) or Lower Sideband (LSSB) along with a suppressed carrier, significantly reducing bandwidth.'};

            % Create SingleSidebandSSBLabel
            app.SingleSidebandSSBLabel = uilabel(app.UIFigure);
            app.SingleSidebandSSBLabel.FontName = 'Times New Roman';
            app.SingleSidebandSSBLabel.FontSize = 14;
            app.SingleSidebandSSBLabel.FontWeight = 'bold';
            app.SingleSidebandSSBLabel.Position = [45 126 143 22];
            app.SingleSidebandSSBLabel.Text = 'Single Sideband (SSB) ';

            % Create PressHeretoSimulateeachTypeButton
            app.PressHeretoSimulateeachTypeButton = uibutton(app.UIFigure, 'push');
            app.PressHeretoSimulateeachTypeButton.ButtonPushedFcn = createCallbackFcn(app, @PressHeretoSimulateeachTypeButtonPushed, true);
            app.PressHeretoSimulateeachTypeButton.FontName = 'Times New Roman';
            app.PressHeretoSimulateeachTypeButton.FontSize = 14;
            app.PressHeretoSimulateeachTypeButton.FontWeight = 'bold';
            app.PressHeretoSimulateeachTypeButton.Position = [366 27 238 23];
            app.PressHeretoSimulateeachTypeButton.Text = 'Press Here to Simulate each Type';

            % Create BackButton
            app.BackButton = uibutton(app.UIFigure, 'push');
            app.BackButton.ButtonPushedFcn = createCallbackFcn(app, @BackButtonPushed, true);
            app.BackButton.FontName = 'Times New Roman';
            app.BackButton.FontSize = 14;
            app.BackButton.FontWeight = 'bold';
            app.BackButton.Position = [45 26 283 24];
            app.BackButton.Text = 'Back';

            % Create Image
            app.Image = uiimage(app.UIFigure);
            app.Image.ScaleMethod = 'stretch';
            app.Image.Position = [366 358 228 85];
            app.Image.ImageSource = 'amplitude_modulation_signal.gif';

            % Create Image2
            app.Image2 = uiimage(app.UIFigure);
            app.Image2.ScaleMethod = 'stretch';
            app.Image2.Position = [366 259 228 94];
            app.Image2.ImageSource = 'DSB_SC.png';

            % Create Image4
            app.Image4 = uiimage(app.UIFigure);
            app.Image4.ScaleMethod = 'stretch';
            app.Image4.Position = [366 59 228 89];
            app.Image4.ImageSource = 'SSB.png';

            % Create Image5
            app.Image5 = uiimage(app.UIFigure);
            app.Image5.ScaleMethod = 'stretch';
            app.Image5.Position = [366 156 228 92];
            app.Image5.ImageSource = 'DSB_LC.png';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = amplitude_modulation_info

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