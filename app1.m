classdef app1 < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                      matlab.ui.Figure
        LimpiarButton                 matlab.ui.control.Button
        GraficarButton                matlab.ui.control.Button
        EjemploRaicesRealesButton     matlab.ui.control.Button
        EjemploRaicesComplejasButton  matlab.ui.control.Button
        CalcularButton                matlab.ui.control.Button
        x2_txt                        matlab.ui.control.Label
        x1_txt                        matlab.ui.control.Label
        cEditField                    matlab.ui.control.NumericEditField
        cEditFieldLabel               matlab.ui.control.Label
        bEditField                    matlab.ui.control.NumericEditField
        bEditFieldLabel               matlab.ui.control.Label
        aEditField                    matlab.ui.control.NumericEditField
        aEditFieldLabel               matlab.ui.control.Label
        ax2bxc0Label                  matlab.ui.control.Label
        x2Label                       matlab.ui.control.Label
        x1Label                       matlab.ui.control.Label
        SistemaparaencontrarlasraicesdeunaecuacioncuadraticaLabel  matlab.ui.control.Label
        UIAxes                        matlab.ui.control.UIAxes
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: EjemploRaicesComplejasButton
        function EjemploRaicesComplejasButtonPushed(app, ~)
            app.aEditField.Value = 1;
            app.bEditField.Value = 2;
            app.cEditField.Value = 5;
        end

        % Button pushed function: EjemploRaicesRealesButton
        function EjemploRaicesRealesButtonPushed(app, ~)
            app.aEditField.Value = 1;
            app.bEditField.Value = 4;
            app.cEditField.Value = 0;
        end

        % Button pushed function: CalcularButton
        function CalcularButtonPushed(app, ~)
            try
                var_a = app.aEditField.Value;
                var_b = app.bEditField.Value;
                var_c = app.cEditField.Value;

                if var_a == 0
                    app.x1_txt.Text = "Indefinido (a=0)";
                    app.x2_txt.Text = "Indefinido (a=0)";
                    return;
                end

                discriminante = var_b^2 - 4*var_a*var_c;

                if discriminante < 0
                    % Manejo de raíces complejas
                    parteReal = -var_b / (2*var_a);
                    parteImag = sqrt(abs(discriminante)) / (2*var_a);
                    app.x1_txt.Text = sprintf("%.2f + %.2fi", parteReal, parteImag);
                    app.x2_txt.Text = sprintf("%.2f - %.2fi", parteReal, parteImag);
                    return;
                end

                raiz = sqrt(discriminante);
                r_x1 = (-var_b + raiz) / (2*var_a);
                r_x2 = (-var_b - raiz) / (2*var_a);

                app.x1_txt.Text = sprintf("%.3f", r_x1);
                app.x2_txt.Text = sprintf("%.3f", r_x2);

            catch
                uialert(app.UIFigure, "Por favor ingrese valores numéricos en a, b y c.", "Error");
            end
        end

        % Button pushed function: GraficarButton
        function GraficarButtonPushed(app, ~)
            % Obtener coeficientes
            var_a = app.aEditField.Value;
            var_b = app.bEditField.Value;
            var_c = app.cEditField.Value;

            % Definir rango inteligente para la gráfica
            if var_a == 0
                x = linspace(-10, 10, 100); % Si es lineal
            else
                % Centrar gráfica en el vértice de la parábola
                vertice_x = -var_b / (2 * var_a);
                rango = 15; % Rango visual alrededor del vértice
                x = linspace(vertice_x - rango, vertice_x + rango, 100);
            end
            
            y = var_a .* x.^2 + var_b .* x + var_c;

            % Limpiar y graficar
            cla(app.UIAxes);
            plot(app.UIAxes, x, y, 'b-', 'LineWidth', 2);
            grid(app.UIAxes, 'on');

            % Etiquetas
            xlabel(app.UIAxes, 'X');
            ylabel(app.UIAxes, 'Y');
            title(app.UIAxes, sprintf('y = %.1fx^2 + %.1fx + %.1f', var_a, var_b, var_c));

            % Marcar raíces si son reales
            discriminante = var_b^2 - 4*var_a*var_c;
            if var_a ~= 0 && discriminante >= 0
                raiz = sqrt(discriminante);
                r_x1 = (-var_b + raiz) / (2*var_a);
                r_x2 = (-var_b - raiz) / (2*var_a);
                
                hold(app.UIAxes, 'on');
                plot(app.UIAxes, r_x1, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
                plot(app.UIAxes, r_x2, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
                yline(app.UIAxes, 0, 'k-'); % Línea del eje X
                hold(app.UIAxes, 'off');
            end
            axis(app.UIAxes, 'tight');
        end

        % Button pushed function: LimpiarButton
        function LimpiarButtonPushed(app, ~)
            app.aEditField.Value = 0;
            app.bEditField.Value = 0;
            app.cEditField.Value = 0;
            app.x1_txt.Text = '';
            app.x2_txt.Text = '';
            cla(app.UIAxes);
            title(app.UIAxes, 'Gráfica Limpia');
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 100 1757 1127];
            app.UIFigure.Name = 'MATLAB App';

            % Create UIAxes
            app.UIAxes = uiaxes(app.UIFigure);
            title(app.UIAxes, 'Title')
            xlabel(app.UIAxes, 'X')
            ylabel(app.UIAxes, 'Y')
            zlabel(app.UIAxes, 'Z')
            app.UIAxes.Position = [285 1 1402 1092];

            % Create SistemaparaencontrarlasraicesdeunaecuacioncuadraticaLabel
            app.SistemaparaencontrarlasraicesdeunaecuacioncuadraticaLabel = uilabel(app.UIFigure);
            app.SistemaparaencontrarlasraicesdeunaecuacioncuadraticaLabel.Position = [9 1092 622 36];
            app.SistemaparaencontrarlasraicesdeunaecuacioncuadraticaLabel.Text = 'Sistema para encontrar las raices de una ecuacion cuadratica';

            % Create x1Label
            app.x1Label = uilabel(app.UIFigure);
            app.x1Label.Position = [13 979 28 22];
            app.x1Label.Text = 'x1 =';

            % Create x2Label
            app.x2Label = uilabel(app.UIFigure);
            app.x2Label.Position = [13 958 28 22];
            app.x2Label.Text = 'x2 =';

            % Create ax2bxc0Label
            app.ax2bxc0Label = uilabel(app.UIFigure);
            app.ax2bxc0Label.Position = [13 937 96 22];
            app.ax2bxc0Label.Text = 'ax^2 + bx + c = 0';

            % Create aEditFieldLabel
            app.aEditFieldLabel = uilabel(app.UIFigure);
            app.aEditFieldLabel.HorizontalAlignment = 'right';
            app.aEditFieldLabel.Position = [13 1071 25 22];
            app.aEditFieldLabel.Text = 'a =';

            % Create aEditField
            app.aEditField = uieditfield(app.UIFigure, 'numeric');
            app.aEditField.Position = [53 1071 100 22];

            % Create bEditFieldLabel
            app.bEditFieldLabel = uilabel(app.UIFigure);
            app.bEditFieldLabel.HorizontalAlignment = 'right';
            app.bEditFieldLabel.Position = [13 1050 25 22];
            app.bEditFieldLabel.Text = 'b =';

            % Create bEditField
            app.bEditField = uieditfield(app.UIFigure, 'numeric');
            app.bEditField.Position = [53 1050 100 22];

            % Create cEditFieldLabel
            app.cEditFieldLabel = uilabel(app.UIFigure);
            app.cEditFieldLabel.HorizontalAlignment = 'right';
            app.cEditFieldLabel.Position = [13 1029 25 22];
            app.cEditFieldLabel.Text = 'c =';

            % Create cEditField
            app.cEditField = uieditfield(app.UIFigure, 'numeric');
            app.cEditField.Position = [53 1029 100 22];

            % Create x1_txt
            app.x1_txt = uilabel(app.UIFigure);
            app.x1_txt.Position = [53 979 233 22];
            app.x1_txt.Text = '';

            % Create x2_txt
            app.x2_txt = uilabel(app.UIFigure);
            app.x2_txt.Position = [53 958 233 22];
            app.x2_txt.Text = '';

            % Create CalcularButton
            app.CalcularButton = uibutton(app.UIFigure, 'push');
            app.CalcularButton.ButtonPushedFcn = createCallbackFcn(app, @CalcularButtonPushed, true);
            app.CalcularButton.Position = [9 915 100 23];
            app.CalcularButton.Text = 'Calcular';

            % Create EjemploRaicesComplejasButton
            app.EjemploRaicesComplejasButton = uibutton(app.UIFigure, 'push');
            app.EjemploRaicesComplejasButton.ButtonPushedFcn = createCallbackFcn(app, @EjemploRaicesComplejasButtonPushed, true);
            app.EjemploRaicesComplejasButton.Position = [9 885 158 23];
            app.EjemploRaicesComplejasButton.Text = 'Ejemplo Raices Complejas';

            % Create EjemploRaicesRealesButton
            app.EjemploRaicesRealesButton = uibutton(app.UIFigure, 'push');
            app.EjemploRaicesRealesButton.ButtonPushedFcn = createCallbackFcn(app, @EjemploRaicesRealesButtonPushed, true);
            app.EjemploRaicesRealesButton.Position = [9 855 139 23];
            app.EjemploRaicesRealesButton.Text = 'Ejemplo Raices Reales';

            % Create GraficarButton
            app.GraficarButton = uibutton(app.UIFigure, 'push');
            app.GraficarButton.ButtonPushedFcn = createCallbackFcn(app, @GraficarButtonPushed, true);
            app.GraficarButton.Position = [9 825 100 23];
            app.GraficarButton.Text = 'Graficar';

            % Create LimpiarButton
            app.LimpiarButton = uibutton(app.UIFigure, 'push');
            app.LimpiarButton.ButtonPushedFcn = createCallbackFcn(app, @LimpiarButtonPushed, true); % <--- CONECTADO
            app.LimpiarButton.Position = [9 795 100 23];
            app.LimpiarButton.Text = 'Limpiar';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = app1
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