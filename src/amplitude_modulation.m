classdef amplitude_modulation < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                  matlab.ui.Figure
        Panel                     matlab.ui.container.Panel
        aEditField                matlab.ui.control.NumericEditField
        aEditFieldLabel           matlab.ui.control.Label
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
        AmplitudeModulationLabel  matlab.ui.control.Label
        ButtonGroup               matlab.ui.container.ButtonGroup
        USSBButton                matlab.ui.control.RadioButton
        LSSBButton                matlab.ui.control.RadioButton
        DSBLCButton               matlab.ui.control.RadioButton
        DSBSCButton               matlab.ui.control.RadioButton
        AMtypesLabel              matlab.ui.control.Label
        RequiredInformationLabel  matlab.ui.control.Label
        CarrierctAccos2fctLabel   matlab.ui.control.Label
        MessagemtAmcos2fmtLabel   matlab.ui.control.Label
        UIAxes_8                  matlab.ui.control.UIAxes
        UIAxes_7                  matlab.ui.control.UIAxes
        UIAxes_6                  matlab.ui.control.UIAxes
        UIAxes_5                  matlab.ui.control.UIAxes
        UIAxes_4                  matlab.ui.control.UIAxes
        UIAxes_3                  matlab.ui.control.UIAxes
        UIAxes_2                  matlab.ui.control.UIAxes
        UIAxes                    matlab.ui.control.UIAxes
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: BackButton
        function BackButtonPushed(app, event)
            % Create a new instance of the second app
            amplitudeInfoApp = amplitude_modulation_info;
    
            % Close the current app window
            delete(app.UIFigure);
    
            % Display the second app window
            amplitudeInfoApp.UIFigure.Visible = 'on';
        end

        % Button pushed function: ModulateButton
        function ModulateButtonPushed(app, event)
            % Get parameter values from the UI
            fs = app.fsEditField.Value;
            Am = app.AmEditField.Value;
            fm = app.fmEditField.Value;
            Ac = app.AcEditField.Value;
            fc = app.fcEditField.Value;
            cyc = app.CyclesSlider.Value;
    
            
            % Time vector
            t = -10:1/fs:10;
        
        
            if app.DSBSCButton.Value == 1
                % DSBSC modulation
                c = Ac * cos(2 * pi * fc * t);
                m = Am * cos(2 * pi * fm * t);
                u = m .* c;
        
                % Plot signals
                plot(app.UIAxes, t, m);axis(app.UIAxes,[0 cyc/fm -Am Am]);
                plot(app.UIAxes_3, t, c);axis(app.UIAxes_3,[0 cyc/fm -Ac Ac]);
                plot(app.UIAxes_5, t, u);axis(app.UIAxes_5,[0 cyc/fm -Am*Ac Am*Ac]);
               
                
                % Plot frequency domain
                M = fftshift(fft(m));
                C = fftshift(fft(c));
                F = linspace(-fs/2, fs/2, length(M));
                plot(app.UIAxes_2, F, abs(M));
                plot(app.UIAxes_4, F, abs(C));
        
                % Modulated signal
                U = fftshift(fft(u));
                plot(app.UIAxes_6, F, abs(U));
        
            elseif app.DSBLCButton.Value == 1
                % DSBLC modulation
                a = app.aEditField.Value;
                m = Am * cos(2 * pi * fm * t);
                c = Ac * cos(2 * pi * fc * t);
                mn = m / abs(max(m));
                u = c .* (1 + a * mn);
                
                % Plot signals
                plot(app.UIAxes, t, m);axis(app.UIAxes,[0 cyc/fm -Am Am]);               
                plot(app.UIAxes_3, t, c);axis(app.UIAxes_3,[0 cyc/fm -Ac Ac]);
                plot(app.UIAxes_5, t, u);axis(app.UIAxes_5,[0 cyc/fm -Ac*(1+a) Ac*(1+a)]);
            
                % Plot frequency domain
                M = fftshift(fft(m));
                C = fftshift(fft(c));
                F = linspace(-fs/2, fs/2, length(M));
                plot(app.UIAxes_2, F, abs(M));
                plot(app.UIAxes_4, F, abs(C));
        
                % Modulated signal
                U = fftshift(fft(u));
                plot(app.UIAxes_6, F, abs(U));
        
            elseif app.LSSBButton.Value == 1
                % LSSB modulation
                m = Am * cos(2 * pi * fm * t);
                c = Ac * cos(2 * pi * fc * t);
                mh = Am * sin(2 * pi * fm * t);
                ch = Ac * sin(2 * pi * fc * t);
                u = m .* c + mh .* ch;
        
                % Plot signals
                plot(app.UIAxes, t, m);axis(app.UIAxes,[0 cyc/fm -Am Am]);  
                plot(app.UIAxes_3, t, c);axis(app.UIAxes_3,[0 cyc/fm -Ac Ac]);
                plot(app.UIAxes_5, t, u);axis(app.UIAxes_5,[0 cyc/fm -Am*Ac Am*Ac]);
        
                % Plot frequency domain
                M = fftshift(fft(m));
                C = fftshift(fft(c));
                F = linspace(-fs/2, fs/2, length(M));
                plot(app.UIAxes_2, F, abs(M));
                plot(app.UIAxes_4, F, abs(C));
        
                % Modulated signal
                U = fftshift(fft(u));
                plot(app.UIAxes_6, F, abs(U));
        
            elseif app.USSBButton.Value == 1
                % USSB modulation
                m = Am * cos(2 * pi * fm * t);
                c = Ac * cos(2 * pi * fc * t);
                mh = Am * sin(2 * pi * fm * t);
                ch = Ac * sin(2 * pi * fc * t);
                u = m .* c - mh .* ch;
        
                % Plot signals
                plot(app.UIAxes, t, m);axis(app.UIAxes,[0 cyc/fm -Am Am]);  
                plot(app.UIAxes_3, t, c);axis(app.UIAxes_3,[0 cyc/fm -Ac Ac]);
                plot(app.UIAxes_5, t, u);axis(app.UIAxes_5,[0 cyc/fm -Am*Ac Am*Ac]);
        
                % Plot frequency domain
                M = fftshift(fft(m));
                C = fftshift(fft(c));
                F = linspace(-fs/2, fs/2, length(M));
                plot(app.UIAxes_2, F, abs(M));
                plot(app.UIAxes_4, F, abs(C));
        
                % Modulated signal
                U = fftshift(fft(u));
                plot(app.UIAxes_6, F, abs(U));
            end
        end

        % Button pushed function: DemodulateButton
        function DemodulateButtonPushed(app, event)
            
            % Get parameter values from the UI
            fs = app.fsEditField.Value;
            Am = app.AmEditField.Value;
            fm = app.fmEditField.Value;
            Ac = app.AcEditField.Value;
            fc = app.fcEditField.Value;
            cyc = app.CyclesSlider.Value;
            
            % Time vector
            t = -10:1/fs:10;
        
            if app.DSBSCButton.Value == 1
                % DSBSC modulation
                m = Am * cos(2*pi*fm*t);
                c = Ac * cos(2*pi*fc*t);
                M = fftshift(fft(m));
                F = linspace(-fs/2, fs/2, length(M));
                u = m .* c;
                y = u .* c;
                LPF = designfilt('lowpassiir', 'FilterOrder', 8, ...
                                 'PassbandFrequency', fc, 'PassbandRipple', 0.2, ...
                                 'SampleRate', fs);
                r = 2/(Ac^2) * filter(LPF, y);
                R = fftshift(fft(r));
        
                % Plot signals
                plot(app.UIAxes_7, t, m, t, r);axis(app.UIAxes_7,[0 cyc/fm -Am Am]);
                % Plot frequency domain
                plot(app.UIAxes_8, F, abs(R));
        
            elseif app.DSBLCButton.Value == 1
                % DSBLC modulation
                a = app.aEditField.Value;
                m = Am * cos(2*pi*fm*t);
                c = Ac * cos(2*pi*fc*t);
                M = fftshift(fft(m));
                F = linspace(-fs/2, fs/2, length(M));
                mn = m / abs(max(m));
                u = c .* (1 + a * mn);
                p = max(0, u);
                y = envelope(p, 30, 'peak');
                r = (y / Ac - 1) / a * abs(max(m));   % envelope = Ac(1 + a*mn), undo the normalisation
                R = fftshift(fft(r));
        
                % Plot signals
                plot(app.UIAxes_7, t, m, t, r);axis(app.UIAxes_7,[0 cyc/fm -Am Am]);
                % Plot frequency domain
                plot(app.UIAxes_8, F, abs(R));
        
            elseif app.LSSBButton.Value == 1
                % LSSB modulation
                m = Am * cos(2*pi*fm*t);
                c = Ac * cos(2*pi*fc*t);
                mh = Am * sin(2*pi*fm*t);
                ch = Ac * sin(2*pi*fc*t);
                u = m .* c + mh .* ch;
                M = fftshift(fft(m));
                F = linspace(-fs/2, fs/2, length(M));
                y = u .* c;
                LPF = designfilt('lowpassiir', 'FilterOrder', 8, ...
                                 'PassbandFrequency', fc, 'PassbandRipple', 0.2, ...
                                 'SampleRate', fs);
                r = (2 / Ac^2) * filter(LPF, y);
                R = fftshift(fft(r));
        
                % Plot signals
                plot(app.UIAxes_7, t, m, t, r);axis(app.UIAxes_7,[0 cyc/fm -Am Am]);
                % Plot frequency domain
                plot(app.UIAxes_8, F, abs(R));
        
            elseif app.USSBButton.Value == 1
                % USSB modulation
                m = Am * cos(2*pi*fm*t);
                c = Ac * cos(2*pi*fc*t);
                mh = Am * sin(2*pi*fm*t);
                ch = Ac * sin(2*pi*fc*t);
                u = m .* c - mh .* ch;
                M = fftshift(fft(m));
                F = linspace(-fs/2, fs/2, length(M));
                y = u .* c;
                LPF = designfilt('lowpassiir', 'FilterOrder', 8, ...
                                 'PassbandFrequency', fc, 'PassbandRipple', 0.2, ...
                                 'SampleRate', fs);
                r = (2 / Ac^2) * filter(LPF, y);
                R = fftshift(fft(r));
        
                % Plot signals
                plot(app.UIAxes_7, t, m, t, r);axis(app.UIAxes_7,[0 cyc/fm -Am Am]);
                % Plot frequency domain
                plot(app.UIAxes_8, F, abs(R));
           
            end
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
            app.UIAxes.Position = [241 342 198 109];

            % Create UIAxes_2
            app.UIAxes_2 = uiaxes(app.Panel);
            title(app.UIAxes_2, 'Message Frequency Domain')
            xlabel(app.UIAxes_2, 'f')
            ylabel(app.UIAxes_2, 'M(f)')
            app.UIAxes_2.FontName = 'Times New Roman';
            app.UIAxes_2.XTickLabelRotation = 0;
            app.UIAxes_2.YTickLabelRotation = 0;
            app.UIAxes_2.ZTickLabelRotation = 0;
            app.UIAxes_2.FontSize = 10;
            app.UIAxes_2.Position = [438 343 198 107];

            % Create UIAxes_3
            app.UIAxes_3 = uiaxes(app.Panel);
            title(app.UIAxes_3, 'Carrier Time Domain')
            xlabel(app.UIAxes_3, 't')
            ylabel(app.UIAxes_3, 'c(t)')
            app.UIAxes_3.FontName = 'Times New Roman';
            app.UIAxes_3.XTickLabelRotation = 0;
            app.UIAxes_3.YTickLabelRotation = 0;
            app.UIAxes_3.ZTickLabelRotation = 0;
            app.UIAxes_3.FontSize = 10;
            app.UIAxes_3.Position = [244 236 198 107];

            % Create UIAxes_4
            app.UIAxes_4 = uiaxes(app.Panel);
            title(app.UIAxes_4, 'Carrier Frequency Domain')
            xlabel(app.UIAxes_4, 'f')
            ylabel(app.UIAxes_4, 'C(F)')
            app.UIAxes_4.FontName = 'Times New Roman';
            app.UIAxes_4.XTickLabelRotation = 0;
            app.UIAxes_4.YTickLabelRotation = 0;
            app.UIAxes_4.ZTickLabelRotation = 0;
            app.UIAxes_4.FontSize = 10;
            app.UIAxes_4.Position = [441 236 198 107];

            % Create UIAxes_5
            app.UIAxes_5 = uiaxes(app.Panel);
            title(app.UIAxes_5, 'Modulated Time Domain')
            xlabel(app.UIAxes_5, 't')
            ylabel(app.UIAxes_5, 'u(t)')
            app.UIAxes_5.FontName = 'Times New Roman';
            app.UIAxes_5.XTickLabelRotation = 0;
            app.UIAxes_5.YTickLabelRotation = 0;
            app.UIAxes_5.ZTickLabelRotation = 0;
            app.UIAxes_5.FontSize = 10;
            app.UIAxes_5.Position = [241 128 201 107];

            % Create UIAxes_6
            app.UIAxes_6 = uiaxes(app.Panel);
            title(app.UIAxes_6, 'Modulated Frequency Domain')
            xlabel(app.UIAxes_6, 'f')
            ylabel(app.UIAxes_6, 'U(f)')
            app.UIAxes_6.FontName = 'Times New Roman';
            app.UIAxes_6.XTickLabelRotation = 0;
            app.UIAxes_6.YTickLabelRotation = 0;
            app.UIAxes_6.ZTickLabelRotation = 0;
            app.UIAxes_6.FontSize = 10;
            app.UIAxes_6.Position = [441 128 198 107];

            % Create UIAxes_7
            app.UIAxes_7 = uiaxes(app.Panel);
            title(app.UIAxes_7, 'Demodulated Time Domain')
            xlabel(app.UIAxes_7, 't')
            ylabel(app.UIAxes_7, 'r(t)')
            app.UIAxes_7.FontName = 'Times New Roman';
            app.UIAxes_7.XTickLabelRotation = 0;
            app.UIAxes_7.YTickLabelRotation = 0;
            app.UIAxes_7.ZTickLabelRotation = 0;
            app.UIAxes_7.Position = [241 4 198 107];

            % Create UIAxes_8
            app.UIAxes_8 = uiaxes(app.Panel);
            title(app.UIAxes_8, 'Demodulated Frequency Domain')
            xlabel(app.UIAxes_8, 'f')
            ylabel(app.UIAxes_8, 'R(f)')
            app.UIAxes_8.FontName = 'Times New Roman';
            app.UIAxes_8.XTickLabelRotation = 0;
            app.UIAxes_8.YTickLabelRotation = 0;
            app.UIAxes_8.ZTickLabelRotation = 0;
            app.UIAxes_8.FontSize = 10;
            app.UIAxes_8.Position = [438 4 198 107];

            % Create MessagemtAmcos2fmtLabel
            app.MessagemtAmcos2fmtLabel = uilabel(app.Panel);
            app.MessagemtAmcos2fmtLabel.FontName = 'Times New Roman';
            app.MessagemtAmcos2fmtLabel.FontSize = 14;
            app.MessagemtAmcos2fmtLabel.FontWeight = 'bold';
            app.MessagemtAmcos2fmtLabel.Position = [15 421 205 22];
            app.MessagemtAmcos2fmtLabel.Text = 'Message: m(t) = Am.cos(2.π.fm.t)';

            % Create CarrierctAccos2fctLabel
            app.CarrierctAccos2fctLabel = uilabel(app.Panel);
            app.CarrierctAccos2fctLabel.FontName = 'Times New Roman';
            app.CarrierctAccos2fctLabel.FontSize = 14;
            app.CarrierctAccos2fctLabel.FontWeight = 'bold';
            app.CarrierctAccos2fctLabel.Position = [15 354 191 22];
            app.CarrierctAccos2fctLabel.Text = 'Carrier:   c(t) = Ac.cos(2.π.fc.t)';

            % Create RequiredInformationLabel
            app.RequiredInformationLabel = uilabel(app.Panel);
            app.RequiredInformationLabel.FontName = 'Times New Roman';
            app.RequiredInformationLabel.FontSize = 14;
            app.RequiredInformationLabel.FontWeight = 'bold';
            app.RequiredInformationLabel.Position = [20 289 143 22];
            app.RequiredInformationLabel.Text = 'Required Information:';

            % Create AMtypesLabel
            app.AMtypesLabel = uilabel(app.Panel);
            app.AMtypesLabel.BackgroundColor = [0 0 0];
            app.AMtypesLabel.HorizontalAlignment = 'center';
            app.AMtypesLabel.FontName = 'Times New Roman';
            app.AMtypesLabel.FontSize = 16;
            app.AMtypesLabel.FontWeight = 'bold';
            app.AMtypesLabel.FontColor = [1 1 1];
            app.AMtypesLabel.Position = [61 221 123 22];
            app.AMtypesLabel.Text = 'AM types';

            % Create ButtonGroup
            app.ButtonGroup = uibuttongroup(app.Panel);
            app.ButtonGroup.Position = [61 128 123 94];

            % Create DSBSCButton
            app.DSBSCButton = uiradiobutton(app.ButtonGroup);
            app.DSBSCButton.Text = 'DSB-SC';
            app.DSBSCButton.FontName = 'Times New Roman';
            app.DSBSCButton.FontWeight = 'bold';
            app.DSBSCButton.Position = [11 67 65 22];
            app.DSBSCButton.Value = true;

            % Create DSBLCButton
            app.DSBLCButton = uiradiobutton(app.ButtonGroup);
            app.DSBLCButton.Text = 'DSB-LC ';
            app.DSBLCButton.FontName = 'Times New Roman';
            app.DSBLCButton.FontWeight = 'bold';
            app.DSBLCButton.Position = [11 45 69 22];

            % Create LSSBButton
            app.LSSBButton = uiradiobutton(app.ButtonGroup);
            app.LSSBButton.Text = 'LSSB';
            app.LSSBButton.FontName = 'Times New Roman';
            app.LSSBButton.FontWeight = 'bold';
            app.LSSBButton.Position = [11 23 65 22];

            % Create USSBButton
            app.USSBButton = uiradiobutton(app.ButtonGroup);
            app.USSBButton.Text = 'USSB';
            app.USSBButton.FontName = 'Times New Roman';
            app.USSBButton.FontWeight = 'bold';
            app.USSBButton.Position = [11 2 65 22];

            % Create AmplitudeModulationLabel
            app.AmplitudeModulationLabel = uilabel(app.Panel);
            app.AmplitudeModulationLabel.BackgroundColor = [0 0 0];
            app.AmplitudeModulationLabel.HorizontalAlignment = 'center';
            app.AmplitudeModulationLabel.FontName = 'Times New Roman';
            app.AmplitudeModulationLabel.FontSize = 20;
            app.AmplitudeModulationLabel.FontWeight = 'bold';
            app.AmplitudeModulationLabel.FontColor = [1 1 1];
            app.AmplitudeModulationLabel.Position = [1 453 639 26];
            app.AmplitudeModulationLabel.Text = 'Amplitude Modulation';

            % Create AmEditFieldLabel
            app.AmEditFieldLabel = uilabel(app.Panel);
            app.AmEditFieldLabel.HorizontalAlignment = 'right';
            app.AmEditFieldLabel.FontName = 'Times New Roman';
            app.AmEditFieldLabel.FontSize = 14;
            app.AmEditFieldLabel.FontWeight = 'bold';
            app.AmEditFieldLabel.Position = [22 392 27 22];
            app.AmEditFieldLabel.Text = 'Am';

            % Create AmEditField
            app.AmEditField = uieditfield(app.Panel, 'numeric');
            app.AmEditField.ValueDisplayFormat = '%.0f';
            app.AmEditField.Position = [61 392 55 22];

            % Create fmEditFieldLabel
            app.fmEditFieldLabel = uilabel(app.Panel);
            app.fmEditFieldLabel.HorizontalAlignment = 'right';
            app.fmEditFieldLabel.FontName = 'Times New Roman';
            app.fmEditFieldLabel.FontSize = 14;
            app.fmEditFieldLabel.FontWeight = 'bold';
            app.fmEditFieldLabel.Position = [128 392 25 22];
            app.fmEditFieldLabel.Text = 'fm';

            % Create fmEditField
            app.fmEditField = uieditfield(app.Panel, 'numeric');
            app.fmEditField.ValueDisplayFormat = '%.0f';
            app.fmEditField.Position = [168 392 52 22];

            % Create fcEditFieldLabel
            app.fcEditFieldLabel = uilabel(app.Panel);
            app.fcEditFieldLabel.HorizontalAlignment = 'right';
            app.fcEditFieldLabel.FontName = 'Times New Roman';
            app.fcEditFieldLabel.FontSize = 14;
            app.fcEditFieldLabel.FontWeight = 'bold';
            app.fcEditFieldLabel.Position = [124 324 25 22];
            app.fcEditFieldLabel.Text = 'fc';

            % Create fcEditField
            app.fcEditField = uieditfield(app.Panel, 'numeric');
            app.fcEditField.ValueDisplayFormat = '%.0f';
            app.fcEditField.Position = [164 324 56 22];

            % Create AcEditFieldLabel
            app.AcEditFieldLabel = uilabel(app.Panel);
            app.AcEditFieldLabel.HorizontalAlignment = 'right';
            app.AcEditFieldLabel.FontName = 'Times New Roman';
            app.AcEditFieldLabel.FontSize = 14;
            app.AcEditFieldLabel.FontWeight = 'bold';
            app.AcEditFieldLabel.Position = [20 324 25 22];
            app.AcEditFieldLabel.Text = 'Ac';

            % Create AcEditField
            app.AcEditField = uieditfield(app.Panel, 'numeric');
            app.AcEditField.ValueDisplayFormat = '%.0f';
            app.AcEditField.Position = [60 324 56 22];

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
            app.fsEditFieldLabel.Position = [19 260 25 22];
            app.fsEditFieldLabel.Text = 'fs';

            % Create fsEditField
            app.fsEditField = uieditfield(app.Panel, 'numeric');
            app.fsEditField.ValueDisplayFormat = '%.0f';
            app.fsEditField.Position = [59 260 57 22];

            % Create aEditFieldLabel
            app.aEditFieldLabel = uilabel(app.Panel);
            app.aEditFieldLabel.HorizontalAlignment = 'right';
            app.aEditFieldLabel.FontName = 'Times New Roman';
            app.aEditFieldLabel.FontSize = 14;
            app.aEditFieldLabel.FontWeight = 'bold';
            app.aEditFieldLabel.Position = [125 260 25 22];
            app.aEditFieldLabel.Text = 'a';

            % Create aEditField
            app.aEditField = uieditfield(app.Panel, 'numeric');
            app.aEditField.Position = [165 260 55 22];

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = amplitude_modulation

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