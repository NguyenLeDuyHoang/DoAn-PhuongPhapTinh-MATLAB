classdef PPTinhApp < matlab.apps.App

    % Used to locate and load the app's XML configuration file
    properties (Access = public, Constant)
        AppConfigFilename = './PPTinhApp.xml'; % File path to the app configuration file containing component layout and settings
    end

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure                        matlab.ui.Figure
        MainGrid                        matlab.ui.container.GridLayout
        TabGroup                        matlab.ui.container.TabGroup
        NhomTab                         matlab.ui.container.Tab
        NhomGrid                        matlab.ui.container.GridLayout
        ThanhVienTable                  matlab.ui.control.Table
        GioiThieuArea                   matlab.ui.control.TextArea
        TieuDeNhomLabel                 matlab.ui.control.Label
        NghiemTab                       matlab.ui.container.Tab
        NghiemGrid                      matlab.ui.container.GridLayout
        NghiemForm                      matlab.ui.container.GridLayout
        BangLapTable                    matlab.ui.control.Table
        GhiChuNghiemArea                matlab.ui.control.TextArea
        SoLanLapField                   matlab.ui.control.EditField
        SoLanLapFieldLabel              matlab.ui.control.Label
        NghiemField                     matlab.ui.control.EditField
        NghiemFieldLabel                matlab.ui.control.Label
        TimNghiemButton                 matlab.ui.control.Button
        VeDoThiButton                   matlab.ui.control.Button
        PhiField                        matlab.ui.control.EditField
        PhiFieldLabel                   matlab.ui.control.Label
        PPNghiemDropDown                matlab.ui.control.DropDown
        PPNghiemDropDownLabel           matlab.ui.control.Label
        SaiSoField                      matlab.ui.control.EditField
        SaiSoFieldLabel                 matlab.ui.control.Label
        BCanField                       matlab.ui.control.EditField
        BCanFieldLabel                  matlab.ui.control.Label
        ACanField                       matlab.ui.control.EditField
        ACanFieldLabel                  matlab.ui.control.Label
        PhuongTrinhField                matlab.ui.control.EditField
        PhuongTrinhFieldLabel           matlab.ui.control.Label
        NghiemKetQuaGrid                matlab.ui.container.GridLayout
        DoThiNghiemAxes                 matlab.ui.control.UIAxes
        NoiSuyTab                       matlab.ui.container.Tab
        NoiSuyGrid                      matlab.ui.container.GridLayout
        NoiSuyForm                      matlab.ui.container.GridLayout
        DaThucArea                      matlab.ui.control.TextArea
        DaThucLabel                     matlab.ui.control.Label
        KetQuaNSField                   matlab.ui.control.EditField
        KetQuaNSFieldLabel              matlab.ui.control.Label
        NoiSuyButton                    matlab.ui.control.Button
        XTimField                       matlab.ui.control.EditField
        XTimFieldLabel                  matlab.ui.control.Label
        PPNoiSuyDropDown                matlab.ui.control.DropDown
        PPNoiSuyDropDownLabel           matlab.ui.control.Label
        YNSField                        matlab.ui.control.EditField
        YNSFieldLabel                   matlab.ui.control.Label
        XNSField                        matlab.ui.control.EditField
        XNSFieldLabel                   matlab.ui.control.Label
        DoThiNoiSuyAxes                 matlab.ui.control.UIAxes
        HoiQuyTab                       matlab.ui.container.Tab
        HoiQuyGrid                      matlab.ui.container.GridLayout
        HoiQuyForm                      matlab.ui.container.GridLayout
        PTHoiQuyArea                    matlab.ui.control.TextArea
        PTHoiQuyLabel                   matlab.ui.control.Label
        KetQuaHQField                   matlab.ui.control.EditField
        KetQuaHQFieldLabel              matlab.ui.control.Label
        HoiQuyButton                    matlab.ui.control.Button
        XDuDoanField                    matlab.ui.control.EditField
        XDuDoanFieldLabel               matlab.ui.control.Label
        PPHoiQuyDropDown                matlab.ui.control.DropDown
        PPHoiQuyDropDownLabel           matlab.ui.control.Label
        YHQField                        matlab.ui.control.EditField
        YHQFieldLabel                   matlab.ui.control.Label
        XHQField                        matlab.ui.control.EditField
        XHQFieldLabel                   matlab.ui.control.Label
        DoThiHoiQuyAxes                 matlab.ui.control.UIAxes
        DaoHamTab                       matlab.ui.container.Tab
        DaoHamGrid                      matlab.ui.container.GridLayout
        DaoHamForm                      matlab.ui.container.GridLayout
        ChiTietDHArea                   matlab.ui.control.TextArea
        KetQuaDHField                   matlab.ui.control.EditField
        KetQuaDHFieldLabel              matlab.ui.control.Label
        DaoHamButton                    matlab.ui.control.Button
        X0Field                         matlab.ui.control.EditField
        X0FieldLabel                    matlab.ui.control.Label
        BacDropDown                     matlab.ui.control.DropDown
        BacDropDownLabel                matlab.ui.control.Label
        PPDaoHamDropDown                matlab.ui.control.DropDown
        PPDaoHamDropDownLabel           matlab.ui.control.Label
        HField                          matlab.ui.control.EditField
        HFieldLabel                     matlab.ui.control.Label
        HamDHField                      matlab.ui.control.EditField
        HamDHFieldLabel                 matlab.ui.control.Label
        YDHField                        matlab.ui.control.EditField
        YDHFieldLabel                   matlab.ui.control.Label
        XDHField                        matlab.ui.control.EditField
        XDHFieldLabel                   matlab.ui.control.Label
        NguonDHDropDown                 matlab.ui.control.DropDown
        NguonDHDropDownLabel            matlab.ui.control.Label
        DoThiDaoHamAxes                 matlab.ui.control.UIAxes
        TichPhanTab                     matlab.ui.container.Tab
        TichPhanGrid                    matlab.ui.container.GridLayout
        TichPhanForm                    matlab.ui.container.GridLayout
        ChiTietTPArea                   matlab.ui.control.TextArea
        KetQuaTPField                   matlab.ui.control.EditField
        KetQuaTPFieldLabel              matlab.ui.control.Label
        TichPhanButton                  matlab.ui.control.Button
        NField                          matlab.ui.control.EditField
        NFieldLabel                     matlab.ui.control.Label
        BTPField                        matlab.ui.control.EditField
        BTPFieldLabel                   matlab.ui.control.Label
        ATPField                        matlab.ui.control.EditField
        ATPFieldLabel                   matlab.ui.control.Label
        PPTichPhanDropDown              matlab.ui.control.DropDown
        PPTichPhanDropDownLabel         matlab.ui.control.Label
        HamTPField                      matlab.ui.control.EditField
        HamTPFieldLabel                 matlab.ui.control.Label
        YTPField                        matlab.ui.control.EditField
        YTPFieldLabel                   matlab.ui.control.Label
        XTPField                        matlab.ui.control.EditField
        XTPFieldLabel                   matlab.ui.control.Label
        NguonTPDropDown                 matlab.ui.control.DropDown
        NguonTPDropDownLabel            matlab.ui.control.Label
        DoThiTichPhanAxes               matlab.ui.control.UIAxes
    end

    % Callbacks that handle component events
    methods

        % Code that executes after component creation
        function startupFcn(app)
            khoiTaoApp(app);
        end

        % Value changed function: PPNghiemDropDown
        function PPNghiemDropDownValueChanged(app, event)
            capNhatPhi(app);
        end

        % Button pushed function: VeDoThiButton
        function VeDoThiButtonPushed(app, event)
            xuLyVeDoThi(app);
        end

        % Button pushed function: TimNghiemButton
        function TimNghiemButtonPushed(app, event)
            xuLyTimNghiem(app);
        end

        % Button pushed function: NoiSuyButton
        function NoiSuyButtonPushed(app, event)
            xuLyNoiSuy(app);
        end

        % Button pushed function: HoiQuyButton
        function HoiQuyButtonPushed(app, event)
            xuLyHoiQuy(app);
        end

        % Value changed function: NguonDHDropDown
        function NguonDHDropDownValueChanged(app, event)
            capNhatNguonDH(app);
        end

        % Value changed function: PPDaoHamDropDown
        function PPDaoHamDropDownValueChanged(app, event)
            capNhatBacSaiSo(app);
        end

        % Button pushed function: DaoHamButton
        function DaoHamButtonPushed(app, event)
            xuLyDaoHam(app);
        end

        % Value changed function: NguonTPDropDown
        function NguonTPDropDownValueChanged(app, event)
            xuLyDoiNguonTP(app);
        end

        % Button pushed function: TichPhanButton
        function TichPhanButtonPushed(app, event)
            xuLyTichPhan(app);
        end
    end

    % App creation
    methods (Access = public)

        % Construct app
        function app = PPTinhApp(varargin)
            app = app@matlab.apps.App(varargin{:});

            if nargout == 0
                clear app
            end
        end
    end
end