.class public Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;
.super Ljava/lang/Object;
.source "CommonAlertDlg.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    return-void
.end method


# virtual methods
.method public create()Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    return-object v0
.end method

.method public dismiss()V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->dismiss()V

    return-void
.end method

.method public isShowing()Z
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->isShowing()Z

    move-result v0

    return v0
.end method

.method public setNegativeButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->access$402(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Ljava/lang/String;)Ljava/lang/String;

    .line 115
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->access$002(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnNegativeClickListener;

    return-object p0
.end method

.method public setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    return-object p0
.end method

.method public setPositiveButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->access$302(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Ljava/lang/String;)Ljava/lang/String;

    .line 109
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->access$102(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$OnPositiveClickListener;

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->access$202(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method public setTvContent(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->access$502(Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method public show()V
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;->mCommonAlertDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg;->show()V

    return-void
.end method
