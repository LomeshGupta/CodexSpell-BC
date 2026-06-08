page 81012 "Sales Staging Card"
{
    PageType = Card;
    SourceTable = "Sales Staging Header";
    Caption = 'Sales Staging';
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Document Type"; Rec."Document Type") { ApplicationArea = all; }
                field("Document No."; Rec."Document No.") { ApplicationArea = all; }
                field("Posted Shipment No."; Rec."Posted Shipment No.")
                {
                    ApplicationArea = all;
                }
                field("Posted Invoice No."; Rec."Posted Invoice No.")
                {
                    ApplicationArea = all;
                }
                field("External Order No."; Rec."External Order No.")
                {
                    ApplicationArea = all;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = all;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = all;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = all;
                }
                field(Status; Rec.Status) { Editable = false; }
                field("Source System"; Rec."Source System")
                {
                    ApplicationArea = all;
                }
                field("location Code"; Rec."location Code")
                {
                    ApplicationArea = all;
                }
            }

            // LINES

            part(Lines; "Sales Staging Lines")
            {
                SubPageLink = "Document Type" = field("Document Type"), "Document No." = field("Document No.");
                ApplicationArea = All;
            }

            // SELL-TO

            group("Sell-to")
            {
                field("Sell-to Name"; Rec."Sell-to Name")
                {
                    ApplicationArea = all;
                }
                field("Sell-to Address"; Rec."Sell-to Address")
                {
                    ApplicationArea = all;
                }
                field("Sell-to Address 2"; Rec."Sell-to Address 2")
                {
                    ApplicationArea = all;
                }
                field("Sell-to City"; Rec."Sell-to City")
                {
                    ApplicationArea = all;
                }
                field("Sell-to County"; Rec."Sell-to County")
                {
                    ApplicationArea = all;
                }
                field("Sell-to Post Code"; Rec."Sell-to Post Code")
                {
                    ApplicationArea = all;
                }
                field("Sell-to Country/Region Code"; Rec."Sell-to Country/Region Code")
                {
                    ApplicationArea = all;
                }
                field("Sell-to Contact"; Rec."Sell-to Contact")
                {
                    ApplicationArea = all;
                }
                field("Sell-to Phone No."; Rec."Sell-to Phone No.")
                {
                    ApplicationArea = all;
                }
                field("Sell-to Email"; Rec."Sell-to Email")
                {
                    ApplicationArea = all;
                }
            }


            // SHIP-TO

            group("Ship-to")
            {
                field("Use Default Ship-to"; Rec."Use Default Ship-to")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Name"; Rec."Ship-to Name")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Address"; Rec."Ship-to Address")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Address 2"; Rec."Ship-to Address 2")
                {
                    ApplicationArea = all;
                }
                field("Ship-to City"; Rec."Ship-to City")
                {
                    ApplicationArea = all;
                }
                field("Ship-to County"; Rec."Ship-to County")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Post Code"; Rec."Ship-to Post Code")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Contact"; Rec."Ship-to Contact")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Phone No."; Rec."Ship-to Phone No.")
                {
                    ApplicationArea = all;
                }
                field("Ship-to Email"; Rec."Ship-to Email")
                {
                    ApplicationArea = all;
                }
            }


            // BILL-TO

            group("Bill-to")
            {
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = all;
                }
                field("Use Custom Bill-to Address"; Rec."Use Custom Bill-to Address")
                {
                    ApplicationArea = all;
                }

                field("Bill-to Name"; Rec."Bill-to Name")
                {
                    ApplicationArea = all;
                }
                field("Bill-to Address"; Rec."Bill-to Address")
                {
                    ApplicationArea = all;
                }
                field("Bill-to Address 2"; Rec."Bill-to Address 2")
                {
                    ApplicationArea = all;
                }
                field("Bill-to City"; Rec."Bill-to City")
                {
                    ApplicationArea = all;
                }
                field("Bill-to County"; Rec."Bill-to County")
                {
                    ApplicationArea = all;
                }
                field("Bill-to Post Code"; Rec."Bill-to Post Code")
                {
                    ApplicationArea = all;
                }
                field("Bill-to Country/Region Code"; Rec."Bill-to Country/Region Code")
                {
                    ApplicationArea = all;
                }
                field("Bill-to Contact"; Rec."Bill-to Contact")
                {
                    ApplicationArea = all;
                }
                field("Bill-to Phone No."; Rec."Bill-to Phone No.")
                {
                    ApplicationArea = all;
                }
                field("Bill-to Email"; Rec."Bill-to Email")
                {
                    ApplicationArea = all;
                }
            }


            // FINANCE

            group(Finance)
            {
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = all;
                }
                field("Prices Including VAT"; Rec."Prices Including VAT")
                {
                    ApplicationArea = all;
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ApplicationArea = all;
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    ApplicationArea = all;
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                    ApplicationArea = all;
                }
            }


            // SYSTEM

            group(System)
            {
                field("Created Date-Time"; Rec."Created Date-Time") { Editable = false; ApplicationArea = all; }
                field("Processed Date-Time"; Rec."Processed Date-Time")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = all;
                }
            }



        }
    }
    actions
    {
        area(Processing)
        {
            group(Process)
            {
                action(ValidateOrder)
                {
                    Caption = 'Validate';
                    Image = Check;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Processor: Codeunit "Sales Staging Process";
                    begin
                        Processor.ValidateStagingHeaderUpdate(Rec);
                        CurrPage.Update(false);
                    end;
                }

                action(CreateAndPost)
                {
                    Caption = 'Create & Post Order';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Processor: Codeunit "Sales Staging Processor";
                    begin
                        Processor.ProcessHeader(Rec);
                        CurrPage.Update(false);
                    end;
                }

                action(RecalculateLines)
                {
                    Caption = 'Recalculate Lines';
                    Image = Calculate;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        Line: Record "Sales Staging Line";
                    begin
                        Line.Reset();
                        Line.SetRange("Document Type", Rec."Document Type");
                        Line.SetRange("Document No.", Rec."Document No.");
                        if Line.FindSet() then
                            repeat
                                Line.Validate(Quantity, Line.Quantity);
                                Line.Modify();
                            until Line.Next() = 0;

                        CurrPage.Update(false);
                    end;
                }

                action(ResetStatus)
                {
                    Caption = 'Reset Status';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if Rec.Status = Rec.Status::Processed then
                            Error('Processed order can not be reset');
                        Rec.Status := Rec.Status::Open;
                        Rec."Error Message" := '';
                        Rec."Processed Date-Time" := 0DT;
                        Rec.Modify();
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }
}