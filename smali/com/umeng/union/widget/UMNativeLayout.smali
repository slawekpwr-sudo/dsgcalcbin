.class public Lcom/umeng/union/widget/UMNativeLayout;
.super Landroid/widget/FrameLayout;
.source "UMNativeLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;
    }
.end annotation


# instance fields
.field private isAttached:Ljava/lang/Boolean;

.field private mListener:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 3
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public getOnStatusListener()Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout;->mListener:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    return-object v0
.end method

.method public onAttachedToWindow()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 2
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout;->isAttached:Ljava/lang/Boolean;

    .line 4
    iget-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout;->mListener:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {v0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onAttached()V

    const/4 v1, 0x1

    .line 6
    invoke-virtual {v0, v1}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onVisibleChanged(Z)V

    :cond_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 4
    iget-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout;->mListener:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {v0, p1}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_0
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 3
    iget-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout;->isAttached:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout;->mListener:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 4
    invoke-virtual {v0, v1}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onVisibleChanged(Z)V

    .line 5
    invoke-virtual {v0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onDetached()V

    .line 7
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout;->isAttached:Ljava/lang/Boolean;

    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .locals 1

    .line 1
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onVisibilityChanged(Landroid/view/View;I)V

    .line 3
    iget-object p1, p0, Lcom/umeng/union/widget/UMNativeLayout;->mListener:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    if-eqz p1, :cond_1

    .line 4
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onVisibleChanged(Z)V

    :cond_1
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowFocusChanged(Z)V

    .line 4
    iget-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout;->mListener:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 5
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onVisibleChanged(Z)V

    :cond_1
    return-void
.end method

.method public onWindowVisibilityChanged(I)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 3
    iget-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout;->mListener:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    if-eqz v0, :cond_1

    .line 4
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->hasWindowFocus()Z

    move-result v1

    if-eqz v1, :cond_0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onVisibleChanged(Z)V

    :cond_1
    return-void
.end method

.method public setOnStatusListener(Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lcom/umeng/union/widget/UMNativeLayout;->mListener:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    if-eqz p1, :cond_2

    .line 2
    iget-object v0, p0, Lcom/umeng/union/widget/UMNativeLayout;->isAttached:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 6
    invoke-virtual {p1}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onAttached()V

    const/4 v0, 0x1

    .line 7
    invoke-virtual {p1, v0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onVisibleChanged(Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 9
    invoke-virtual {p1, v0}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onVisibleChanged(Z)V

    .line 10
    invoke-virtual {p1}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->onDetached()V

    :cond_2
    :goto_0
    return-void
.end method
