.class public Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;
.super Ljava/lang/Object;
.source "IconTitleDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    return-void
.end method


# virtual methods
.method public create()Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->create()V

    .line 142
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    return-object v0
.end method

.method public dismiss()V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->dismiss()V

    return-void
.end method

.method public getWindow()Landroid/view/Window;
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    return-object v0
.end method

.method public isShowing()Z
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->isShowing()Z

    move-result v0

    return v0
.end method

.method public setPositiveButton(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->access$002(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;

    return-object p0
.end method

.method public setPositiveButton(Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-static {v0, p2}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->access$002(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;

    .line 112
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->access$202(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method public setSureTextColor(I)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->access$402(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;I)I

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->access$102(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method public setTitleTextColor(I)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->access$302(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;I)I

    return-object p0
.end method

.method public setTvContent(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->access$502(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method public setTvContent(Z)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->access$602(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Z)Z

    return-object p0
.end method

.method public show()V
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$Builder;->mIconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->show()V

    return-void
.end method
