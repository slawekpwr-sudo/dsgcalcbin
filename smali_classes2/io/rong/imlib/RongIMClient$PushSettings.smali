.class final enum Lio/rong/imlib/RongIMClient$PushSettings;
.super Ljava/lang/Enum;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongIMClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "PushSettings"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/RongIMClient$PushSettings;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/RongIMClient$PushSettings;

.field public static final enum PUSH_SETTINGS_LANGUAGE:Lio/rong/imlib/RongIMClient$PushSettings;

.field public static final enum PUSH_SETTINGS_RECEIVE:Lio/rong/imlib/RongIMClient$PushSettings;

.field public static final enum PUSH_SETTINGS_SHOW_CONTENT:Lio/rong/imlib/RongIMClient$PushSettings;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 9826
    new-instance v0, Lio/rong/imlib/RongIMClient$PushSettings;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "PUSH_SETTINGS_LANGUAGE"

    invoke-direct {v0, v3, v1, v2}, Lio/rong/imlib/RongIMClient$PushSettings;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/RongIMClient$PushSettings;->PUSH_SETTINGS_LANGUAGE:Lio/rong/imlib/RongIMClient$PushSettings;

    .line 9827
    new-instance v0, Lio/rong/imlib/RongIMClient$PushSettings;

    const/4 v3, 0x2

    const-string v4, "PUSH_SETTINGS_SHOW_CONTENT"

    invoke-direct {v0, v4, v2, v3}, Lio/rong/imlib/RongIMClient$PushSettings;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/RongIMClient$PushSettings;->PUSH_SETTINGS_SHOW_CONTENT:Lio/rong/imlib/RongIMClient$PushSettings;

    .line 9828
    new-instance v0, Lio/rong/imlib/RongIMClient$PushSettings;

    const/4 v4, 0x3

    const-string v5, "PUSH_SETTINGS_RECEIVE"

    invoke-direct {v0, v5, v3, v4}, Lio/rong/imlib/RongIMClient$PushSettings;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/RongIMClient$PushSettings;->PUSH_SETTINGS_RECEIVE:Lio/rong/imlib/RongIMClient$PushSettings;

    new-array v0, v4, [Lio/rong/imlib/RongIMClient$PushSettings;

    .line 9825
    sget-object v4, Lio/rong/imlib/RongIMClient$PushSettings;->PUSH_SETTINGS_LANGUAGE:Lio/rong/imlib/RongIMClient$PushSettings;

    aput-object v4, v0, v1

    sget-object v1, Lio/rong/imlib/RongIMClient$PushSettings;->PUSH_SETTINGS_SHOW_CONTENT:Lio/rong/imlib/RongIMClient$PushSettings;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imlib/RongIMClient$PushSettings;->PUSH_SETTINGS_RECEIVE:Lio/rong/imlib/RongIMClient$PushSettings;

    aput-object v1, v0, v3

    sput-object v0, Lio/rong/imlib/RongIMClient$PushSettings;->$VALUES:[Lio/rong/imlib/RongIMClient$PushSettings;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 9830
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 9831
    iput p3, p0, Lio/rong/imlib/RongIMClient$PushSettings;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/RongIMClient$PushSettings;
    .locals 1

    .line 9825
    const-class v0, Lio/rong/imlib/RongIMClient$PushSettings;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/RongIMClient$PushSettings;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/RongIMClient$PushSettings;
    .locals 1

    .line 9825
    sget-object v0, Lio/rong/imlib/RongIMClient$PushSettings;->$VALUES:[Lio/rong/imlib/RongIMClient$PushSettings;

    invoke-virtual {v0}, [Lio/rong/imlib/RongIMClient$PushSettings;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/RongIMClient$PushSettings;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 9837
    iget v0, p0, Lio/rong/imlib/RongIMClient$PushSettings;->value:I

    return v0
.end method
