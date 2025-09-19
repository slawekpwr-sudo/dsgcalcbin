.class Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$1;
.super Ljava/lang/Object;
.source "DevSelectDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 72
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->onBtnTap(I[Ljava/lang/String;)V

    return-void
.end method
