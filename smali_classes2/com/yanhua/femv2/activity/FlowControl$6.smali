.class Lcom/yanhua/femv2/activity/FlowControl$6;
.super Ljava/lang/Object;
.source "FlowControl.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FlowControl;->reSizeInputHeight()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FlowControl;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FlowControl;)V
    .locals 0

    .line 445
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$6;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 4

    .line 448
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 449
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl$6;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/FlowControl;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 451
    sget v1, Lio/rong/imkit/utilities/RongUtils;->screenHeight:I

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v0

    sub-int/2addr v1, v2

    .line 452
    sget v0, Lio/rong/imkit/utilities/RongUtils;->screenHeight:I

    div-int/lit8 v0, v0, 0x3

    const/4 v2, 0x0

    if-le v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/16 v3, 0x22b8

    if-eqz v0, :cond_1

    .line 456
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$6;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/FlowControl;->mPresenter:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    div-int/lit8 v1, v1, 0x2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 457
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 456
    invoke-virtual {v0, v2, v3, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 460
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$6;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/FlowControl;->mPresenter:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
