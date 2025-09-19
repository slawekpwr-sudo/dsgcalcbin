.class Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$1;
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


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 109
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->mClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_0

    .line 110
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;->mClickListener:Landroid/content/DialogInterface$OnClickListener;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/PinCheckDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/PinCheckDlg;

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_0
    return-void
.end method
