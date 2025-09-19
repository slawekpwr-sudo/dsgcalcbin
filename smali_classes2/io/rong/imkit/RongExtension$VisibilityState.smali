.class final enum Lio/rong/imkit/RongExtension$VisibilityState;
.super Ljava/lang/Enum;
.source "RongExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/RongExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "VisibilityState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imkit/RongExtension$VisibilityState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imkit/RongExtension$VisibilityState;

.field public static final enum EXTENSION_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;

.field public static final enum MENUCONTAINER_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 339
    new-instance v0, Lio/rong/imkit/RongExtension$VisibilityState;

    const/4 v1, 0x0

    const-string v2, "EXTENSION_VISIBLE"

    invoke-direct {v0, v2, v1}, Lio/rong/imkit/RongExtension$VisibilityState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imkit/RongExtension$VisibilityState;->EXTENSION_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;

    .line 340
    new-instance v0, Lio/rong/imkit/RongExtension$VisibilityState;

    const/4 v2, 0x1

    const-string v3, "MENUCONTAINER_VISIBLE"

    invoke-direct {v0, v3, v2}, Lio/rong/imkit/RongExtension$VisibilityState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imkit/RongExtension$VisibilityState;->MENUCONTAINER_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/rong/imkit/RongExtension$VisibilityState;

    .line 338
    sget-object v3, Lio/rong/imkit/RongExtension$VisibilityState;->EXTENSION_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;

    aput-object v3, v0, v1

    sget-object v1, Lio/rong/imkit/RongExtension$VisibilityState;->MENUCONTAINER_VISIBLE:Lio/rong/imkit/RongExtension$VisibilityState;

    aput-object v1, v0, v2

    sput-object v0, Lio/rong/imkit/RongExtension$VisibilityState;->$VALUES:[Lio/rong/imkit/RongExtension$VisibilityState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 338
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imkit/RongExtension$VisibilityState;
    .locals 1

    .line 338
    const-class v0, Lio/rong/imkit/RongExtension$VisibilityState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imkit/RongExtension$VisibilityState;

    return-object p0
.end method

.method public static values()[Lio/rong/imkit/RongExtension$VisibilityState;
    .locals 1

    .line 338
    sget-object v0, Lio/rong/imkit/RongExtension$VisibilityState;->$VALUES:[Lio/rong/imkit/RongExtension$VisibilityState;

    invoke-virtual {v0}, [Lio/rong/imkit/RongExtension$VisibilityState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imkit/RongExtension$VisibilityState;

    return-object v0
.end method
