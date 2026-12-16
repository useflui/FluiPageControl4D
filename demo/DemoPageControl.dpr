program DemoPageControl;

uses
  Vcl.Forms,
  UFormDemo in 'UFormDemo.pas' {FormDemo};

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormDemo, FormDemo);
  Application.Run;
end.
