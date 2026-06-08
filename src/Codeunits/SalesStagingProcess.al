codeunit 81000 "Sales Staging Processor"
{
    procedure ProcessHeader(var StagingHeader: Record "Sales Staging Header")
    var
        ProcesS: Codeunit "Sales staging Process";
    begin
        if StagingHeader.Status = StagingHeader.Status::Processed then
            exit;
        ClearLastError();

        if not ProcesS.run(StagingHeader) then begin
            StagingHeader.Status := StagingHeader.Status::Error;
            StagingHeader."Error Message" := CopyStr(GetLastErrorText(), 1, 250);
            StagingHeader.Modify();
        end;
    end;


}
