.class Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;
.super Ljava/lang/Object;
.source "HexFillDlg.java"

# interfaces
.implements Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/HexFillDlg;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSegmentChanged(I)V
    .locals 5

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/HexFillDlg;)I

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->access$002(Lcom/yanhua/femv2/ui/dlg/HexFillDlg;I)I

    .line 87
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/HexFillDlg;)I

    move-result p1

    const/4 v0, 0x0

    const v1, 0x7f09024a

    const/16 v2, 0x8

    const v3, 0x7f090150

    if-eqz p1, :cond_2

    const/4 v4, 0x1

    if-eq p1, v4, :cond_1

    goto :goto_0

    .line 93
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-virtual {p1, v3}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 94
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 89
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-virtual {p1, v3}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 90
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/HexFillDlg$2;->this$0:Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method
