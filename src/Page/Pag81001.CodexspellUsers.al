page 81001 "Codexspell Users"
{
    // ApplicationArea = All;
    Caption = 'Codexspell Users';
    PageType = ListPart;
    SourceTable = "Codexspell Users";
    UsageCategory = Administration;
    // AutoSplitKey = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("User Name"; Rec."User Name")
                {
                    ToolTip = 'Specifies the value of the User Name field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Full Name"; Rec."Full Name")
                {
                    ToolTip = 'Specifies the value of the Full Name field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Phone; Rec.Phone)
                {
                    ToolTip = 'Specifies the value of the Phone field.', Comment = '%';
                    ApplicationArea = All;
                    ExtendedDatatype = PhoneNo;
                }
                field(Email; Rec.Email)
                {
                    ToolTip = 'Specifies the value of the Email field.', Comment = '%';
                    ApplicationArea = All;
                    ExtendedDatatype = EMail;
                }
                field(Password; Rec.Password)
                {
                    ToolTip = 'Specifies the value of the Password field.', Comment = '%';
                    ApplicationArea = All;
                    ExtendedDatatype = Masked;
                    Editable = false;
                    trigger OnAssistEdit()
                    var
                        PasswordDialog: Page "Password Management Dialog";
                        base64: Codeunit "Base64 Convert";
                    begin
                        if Confirm('Do you want to change the password?') then begin
                            if PasswordDialog.RunModal() = Action::OK then begin
                                Rec.Password := base64.ToBase64(passwordDialog.GetPasswordSecretValue());
                                Rec.Modify();
                            end;
                        end;
                    end;
                }
                field("Default location"; Rec."Default location")
                {
                    ToolTip = 'Specifies the value of the Default location field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Purchase Order Access"; Rec."Purchase Order Access")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchase Order Access field.', Comment = '%';
                }
            }
        }
    }
    local procedure EditNavPassword()
    var
        PasswordDialogManagement: Codeunit "Password Dialog Management";
        LocalPassword: SecretText;
    begin
        Rec.TestField("User Name");

        CurrPage.SaveRecord();
        Commit();

        // LocalPassword := PasswordDialogManagement.OpenSecretPasswordDialog();

        // if LocalPassword.IsEmpty() then
        //     exit;

        // Rec.Password := LocalPassword.Unwrap();
        CurrPage.Update(false);
    end;



}
