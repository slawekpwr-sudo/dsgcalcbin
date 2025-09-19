.class Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg$1;
.super Ljava/lang/Object;
.source "DevConnTypeDlg.java"

# interfaces
.implements Lcn/carbs/android/segmentcontrolview/library/SegmentControlView$OnSegmentChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/DevConnTypeDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSegmentChanged(I)V
    .locals 2

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "new selected index:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DevConnType"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
