.class Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$2;
.super Ljava/lang/Object;
.source "PinCheckDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->init(Ljava/util/Map;Lcom/yanhua/femv2/xml/mode/PinConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;

.field final synthetic val$checkResult:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$2;->val$checkResult:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 116
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->mClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_1

    .line 117
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->mClickListener:Landroid/content/DialogInterface$OnClickListener;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;

    .line 118
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$2;->val$checkResult:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v1, 0x1001

    .line 117
    :goto_0
    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_1
    return-void
.end method
