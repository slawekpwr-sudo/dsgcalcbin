.class public abstract Lcom/umeng/union/UMNativeAD;
.super Lcom/umeng/union/internal/u;
.source "UMNativeAD.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/internal/u;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract bindView(Landroid/content/Context;Lcom/umeng/union/widget/UMNativeLayout;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/umeng/union/widget/UMNativeLayout;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract getContent()Ljava/lang/String;
.end method

.method public abstract getIconUrl()Ljava/lang/String;
.end method

.method public abstract getImageUrl()Ljava/lang/String;
.end method

.method public abstract getTitle()Ljava/lang/String;
.end method
