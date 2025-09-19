.class public final enum Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;
.super Ljava/lang/Enum;
.source "PullToRefreshBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Orientation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

.field public static final enum HORIZONTAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

.field public static final enum VERTICAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1510
    new-instance v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    const/4 v1, 0x0

    const-string v2, "VERTICAL"

    invoke-direct {v0, v2, v1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->VERTICAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    new-instance v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    const/4 v2, 0x1

    const-string v3, "HORIZONTAL"

    invoke-direct {v0, v3, v2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->HORIZONTAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    .line 1509
    sget-object v3, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->VERTICAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    aput-object v3, v0, v1

    sget-object v1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->HORIZONTAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    aput-object v1, v0, v2

    sput-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->$VALUES:[Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1509
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;
    .locals 1

    .line 1509
    const-class v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    return-object p0
.end method

.method public static values()[Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;
    .locals 1

    .line 1509
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->$VALUES:[Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    invoke-virtual {v0}, [Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    return-object v0
.end method
