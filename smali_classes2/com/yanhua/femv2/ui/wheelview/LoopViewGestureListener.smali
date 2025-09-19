.class final Lcom/yanhua/femv2/ui/wheelview/LoopViewGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "LoopViewGestureListener.java"


# instance fields
.field final loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/wheelview/LoopView;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopViewGestureListener;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    return-void
.end method


# virtual methods
.method public final onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 22
    iget-object p1, p0, Lcom/yanhua/femv2/ui/wheelview/LoopViewGestureListener;->loopView:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {p1, p4}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->scrollBy(F)V

    const/4 p1, 0x1

    return p1
.end method
