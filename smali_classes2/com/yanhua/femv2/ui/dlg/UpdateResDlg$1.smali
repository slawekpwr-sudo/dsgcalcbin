.class Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$1;
.super Ljava/lang/Object;
.source "UpdateResDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 60
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/ui/dlg/UpdateResDlg;->onBtnTap(I[Ljava/lang/String;)V

    return-void
.end method
