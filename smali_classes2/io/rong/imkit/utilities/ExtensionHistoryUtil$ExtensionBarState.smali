.class public final enum Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;
.super Ljava/lang/Enum;
.source "ExtensionHistoryUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/utilities/ExtensionHistoryUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ExtensionBarState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

.field public static final enum NORMAL:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

.field public static final enum VOICE:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 66
    new-instance v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    const/4 v1, 0x0

    const-string v2, "NORMAL"

    invoke-direct {v0, v2, v1}, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->NORMAL:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    new-instance v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    const/4 v2, 0x1

    const-string v3, "VOICE"

    invoke-direct {v0, v3, v2}, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->VOICE:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    .line 65
    sget-object v3, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->NORMAL:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    aput-object v3, v0, v1

    sget-object v1, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->VOICE:Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    aput-object v1, v0, v2

    sput-object v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->$VALUES:[Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;
    .locals 1

    .line 65
    const-class v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    return-object p0
.end method

.method public static values()[Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;
    .locals 1

    .line 65
    sget-object v0, Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->$VALUES:[Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    invoke-virtual {v0}, [Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imkit/utilities/ExtensionHistoryUtil$ExtensionBarState;

    return-object v0
.end method
