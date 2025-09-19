.class public final enum Lio/rong/imkit/widget/AutoRefreshListView$State;
.super Ljava/lang/Enum;
.source "AutoRefreshListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/widget/AutoRefreshListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imkit/widget/AutoRefreshListView$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imkit/widget/AutoRefreshListView$State;

.field public static final enum REFRESHING:Lio/rong/imkit/widget/AutoRefreshListView$State;

.field public static final enum RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 19
    new-instance v0, Lio/rong/imkit/widget/AutoRefreshListView$State;

    const/4 v1, 0x0

    const-string v2, "REFRESHING"

    invoke-direct {v0, v2, v1}, Lio/rong/imkit/widget/AutoRefreshListView$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imkit/widget/AutoRefreshListView$State;->REFRESHING:Lio/rong/imkit/widget/AutoRefreshListView$State;

    .line 20
    new-instance v0, Lio/rong/imkit/widget/AutoRefreshListView$State;

    const/4 v2, 0x1

    const-string v3, "RESET"

    invoke-direct {v0, v3, v2}, Lio/rong/imkit/widget/AutoRefreshListView$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imkit/widget/AutoRefreshListView$State;->RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/rong/imkit/widget/AutoRefreshListView$State;

    .line 18
    sget-object v3, Lio/rong/imkit/widget/AutoRefreshListView$State;->REFRESHING:Lio/rong/imkit/widget/AutoRefreshListView$State;

    aput-object v3, v0, v1

    sget-object v1, Lio/rong/imkit/widget/AutoRefreshListView$State;->RESET:Lio/rong/imkit/widget/AutoRefreshListView$State;

    aput-object v1, v0, v2

    sput-object v0, Lio/rong/imkit/widget/AutoRefreshListView$State;->$VALUES:[Lio/rong/imkit/widget/AutoRefreshListView$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imkit/widget/AutoRefreshListView$State;
    .locals 1

    .line 18
    const-class v0, Lio/rong/imkit/widget/AutoRefreshListView$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imkit/widget/AutoRefreshListView$State;

    return-object p0
.end method

.method public static values()[Lio/rong/imkit/widget/AutoRefreshListView$State;
    .locals 1

    .line 18
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$State;->$VALUES:[Lio/rong/imkit/widget/AutoRefreshListView$State;

    invoke-virtual {v0}, [Lio/rong/imkit/widget/AutoRefreshListView$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imkit/widget/AutoRefreshListView$State;

    return-object v0
.end method
