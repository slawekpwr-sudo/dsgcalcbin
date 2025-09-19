.class final enum Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;
.super Ljava/lang/Enum;
.source "AMapLocationActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/plugin/location/AMapLocationActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "ScrollDirection"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

.field public static final enum SCROLL_DOWN:Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

.field public static final enum SCROLL_UP:Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 514
    new-instance v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    const/4 v1, 0x0

    const-string v2, "SCROLL_UP"

    invoke-direct {v0, v2, v1}, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;->SCROLL_UP:Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    .line 515
    new-instance v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    const/4 v2, 0x1

    const-string v3, "SCROLL_DOWN"

    invoke-direct {v0, v3, v2}, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;->SCROLL_DOWN:Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    .line 513
    sget-object v3, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;->SCROLL_UP:Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    aput-object v3, v0, v1

    sget-object v1, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;->SCROLL_DOWN:Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    aput-object v1, v0, v2

    sput-object v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;->$VALUES:[Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 513
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;
    .locals 1

    .line 513
    const-class v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    return-object p0
.end method

.method public static values()[Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;
    .locals 1

    .line 513
    sget-object v0, Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;->$VALUES:[Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    invoke-virtual {v0}, [Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imkit/plugin/location/AMapLocationActivity$ScrollDirection;

    return-object v0
.end method
