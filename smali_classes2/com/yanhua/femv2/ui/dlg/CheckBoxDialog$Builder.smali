.class public Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
.super Ljava/lang/Object;
.source "CheckBoxDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    return-void
.end method


# virtual methods
.method public create()Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    return-object v0
.end method

.method public dismiss()V
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->dismiss()V

    return-void
.end method

.method public getWindow()Landroid/view/Window;
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    return-object v0
.end method

.method public isShowing()Z
    .locals 1

    .line 252
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->isShowing()Z

    move-result v0

    return v0
.end method

.method public setCancelTextColor(I)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$802(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I

    return-object p0
.end method

.method public setCancelTextSize(I)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$1102(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I

    return-object p0
.end method

.method public setCheckBoxStatus(Z)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$402(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Z)Z

    return-object p0
.end method

.method public setCheckClickListener(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$202(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnCheckClickListener;

    return-object p0
.end method

.method public setNegativeButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$602(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Ljava/lang/String;)Ljava/lang/String;

    .line 185
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$002(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;

    return-object p0
.end method

.method public setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    return-object p0
.end method

.method public setPositiveButton(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$102(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;

    return-object p0
.end method

.method public setPositiveButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p2}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$102(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnSureClickListener;

    .line 179
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$502(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method public setSureTextColor(I)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$1002(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I

    return-object p0
.end method

.method public setSureTextSize(I)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$1302(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$302(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method public setTitleGong(Z)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$702(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Z)Z

    return-object p0
.end method

.method public setTitleTextColor(I)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$902(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I

    return-object p0
.end method

.method public setTitleTextSize(I)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$1202(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;I)I

    return-object p0
.end method

.method public setTvContent(Ljava/lang/CharSequence;)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$1402(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    return-object p0
.end method

.method public setTvContent(Z)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$1502(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Z)Z

    return-object p0
.end method

.method public sheCheckboxShowState(Z)Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->access$1602(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;Z)Z

    return-object p0
.end method

.method public show()V
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$Builder;->mcheckboxDlg:Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->show()V

    return-void
.end method
