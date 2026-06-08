page 81000 "Codexspell Setup"
{
    ApplicationArea = All;
    Caption = 'Codexspell Setup';
    PageType = Card;
    SourceTable = "Codexspell Setup";
    UsageCategory = Administration;
    DeleteAllowed = false;
    InsertAllowed = false;


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Start Date field.', Comment = '%';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the End Date field.', Comment = '%';
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Approval Status field.', Comment = '%';
                }

                field("Purchase Order Type"; Rec."Purchase Order Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchase Order Type field.', Comment = '%';
                }
                field(Enabled; Rec.Enabled)
                {
                    ApplicationArea = all;
                    trigger OnValidate()
                    var
                        webservice: Codeunit "Web Service Management";
                        object: Option ,,,,,"Codeunit",,,"Page","Query";
                        Web: Record "Web Service Aggregate";
                    begin
                        if Rec.Enabled = true then begin
                            webservice.CreateTenantWebService(object::Page, 81000, 'Codexspell Setup', true);
                            webservice.CreateTenantWebService(object::Page, 81001, 'Codexspell users', true);
                            webservice.CreateTenantWebService(object::Page, 81003, 'Codexspell Loginlogs', true);
                            webservice.CreateTenantWebService(object::Page, 81004, 'lines', true);
                            webservice.CreateTenantWebService(object::Page, 81005, 'Sales Tiles', true);
                            webservice.CreateTenantWebService(object::Page, 81006, 'salesheaderstagings', true);
                            webservice.CreateTenantWebService(object::Page, 81007, 'CustomerAPIs', true);
                            webservice.CreateTenantWebService(object::Page, 81008, 'ProductAPI', true);
                        end else begin
                            webservice.LoadRecords(web);
                            Web.Reset();
                            Web.SetRange("Object Type", object::Page);
                            Web.SetRange("Object ID", 81000, 81006);
                            if web.FindFirst() then begin
                                repeat
                                    webservice.DeleteWebService(Web);
                                until Web.Next() = 0;
                            end;
                        end;
                    end;
                }
            }

            part("Codexspell Users"; "Codexspell Users")
            {
                ApplicationArea = all;
                UpdatePropagation = Both;
                // SubPageLink = "User ID" = field("User ID");
                Visible = true;
                Editable = true;

            }


            part("Codexpell Purchase Approval"; "Codexpell Purchase Approval")
            {
                ApplicationArea = all;
                UpdatePropagation = Both;
                Enabled = Rec."Approval Status" = Rec."Approval Status"::Active;
                // SubPageLink = "User ID" = field("User ID");
                Visible = true;
                Editable = true;

            }

        }
    }
    actions
    {
        area(Processing)
        {
            action("Login Session Logs")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "Login Sessions - CodexSpell";
                RunPageMode = View;
            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

    end;

    var
        u: page "User Card";


}
