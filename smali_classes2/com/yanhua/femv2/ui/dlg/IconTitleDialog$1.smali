.class Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$1;
.super Ljava/lang/Object;
.source "IconTitleDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->show(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

.field final synthetic val$iconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$1;->this$0:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$1;->val$iconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 86
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$1;->val$iconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->access$000(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 87
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$1;->val$iconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;->access$000(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;)Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$1;->val$iconTitleDialog:Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/yanhua/femv2/ui/dlg/IconTitleDialog$OnSureClickListener;->onSureClick(Lcom/yanhua/femv2/ui/dlg/IconTitleDialog;I)V

    :cond_0
    return-void
.end method
