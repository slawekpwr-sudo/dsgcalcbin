.class public Lme/kareluo/ui/PopHorizontalScrollView;
.super Landroid/widget/HorizontalScrollView;
.source "PopHorizontalScrollView.java"

# interfaces
.implements Lme/kareluo/ui/PopLayout$OnBulgeChangeCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public onBulgeChanged(II)V
    .locals 2

    .line 29
    invoke-virtual {p0}, Lme/kareluo/ui/PopHorizontalScrollView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 30
    invoke-virtual {p0, v0}, Lme/kareluo/ui/PopHorizontalScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 31
    instance-of v1, v0, Lme/kareluo/ui/PopLayout$OnBulgeChangeCallback;

    if-eqz v1, :cond_0

    .line 32
    check-cast v0, Lme/kareluo/ui/PopLayout$OnBulgeChangeCallback;

    invoke-interface {v0, p1, p2}, Lme/kareluo/ui/PopLayout$OnBulgeChangeCallback;->onBulgeChanged(II)V

    :cond_0
    return-void
.end method
