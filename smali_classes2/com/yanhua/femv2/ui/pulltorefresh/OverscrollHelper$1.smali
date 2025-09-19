.class synthetic Lcom/yanhua/femv2/ui/pulltorefresh/OverscrollHelper$1;
.super Ljava/lang/Object;
.source "OverscrollHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/pulltorefresh/OverscrollHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 105
    invoke-static {}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->values()[Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/OverscrollHelper$1;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    :try_start_0
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/OverscrollHelper$1;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->HORIZONTAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/OverscrollHelper$1;->$SwitchMap$com$yanhua$femv2$ui$pulltorefresh$PullToRefreshBase$Orientation:[I

    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->VERTICAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
