page 81009 "Password Management Dialog"
{
    PageType = StandardDialog;
    Caption = 'Enter Password';

    layout
    {
        area(Content)
        {
            field(Password; PasswordValue)
            {
                ApplicationArea = All;
                Caption = 'Password';
                ExtendedDatatype = Masked;
                ToolTip = 'Specifies the password for this task. The password must consist of 8 or more characters, at least one uppercase letter, one lowercase letter, and one number.';
            }
            field(ConfirmPassword; ConfirmPasswordValue)
            {
                ApplicationArea = All;
                Caption = 'Confirm Password';
                ExtendedDatatype = Masked;
                ToolTip = 'Specifies the password repeated.';
            }
        }
    }
    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = Action::OK then begin
            if PasswordValue <> ConfirmPasswordValue then begin
                Message('The password and the confirm password do not match.');
                exit(false);
            end;
            ValidPassword := true;
            exit(ValidPassword);
        end;
    end;

    procedure GetPasswordSecretValue() Password: Text
    begin
        if ValidPassword then
            Password := PasswordValue;
    end;

    var
        PasswordValue: Text;
        ValidPassword: Boolean;
        ConfirmPasswordValue: Text;
        OldPasswordValue: Text;
}
