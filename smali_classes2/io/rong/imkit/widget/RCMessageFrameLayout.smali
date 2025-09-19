.class public Lio/rong/imkit/widget/RCMessageFrameLayout;
.super Landroid/widget/FrameLayout;
.source "RCMessageFrameLayout.java"


# instance fields
.field private mOldDrawable:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public getBackgroundDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 32
    iget-object v0, p0, Lio/rong/imkit/widget/RCMessageFrameLayout;->mOldDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public setBackgroundResource(I)V
    .locals 0

    .line 25
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 26
    invoke-virtual {p0}, Lio/rong/imkit/widget/RCMessageFrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/widget/RCMessageFrameLayout;->mOldDrawable:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x0

    .line 27
    invoke-virtual {p0, p1}, Lio/rong/imkit/widget/RCMessageFrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x0

    .line 28
    invoke-virtual {p0, p1, p1, p1, p1}, Lio/rong/imkit/widget/RCMessageFrameLayout;->setPadding(IIII)V

    return-void
.end method
