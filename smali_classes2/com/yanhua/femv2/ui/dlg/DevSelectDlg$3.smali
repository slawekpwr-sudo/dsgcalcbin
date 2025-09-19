.class Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$3;
.super Ljava/lang/Object;
.source "DevSelectDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->resetDirLs(Ljava/lang/String;)V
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

    .line 207
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 210
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 211
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$300(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;Ljava/lang/String;)V

    return-void
.end method
