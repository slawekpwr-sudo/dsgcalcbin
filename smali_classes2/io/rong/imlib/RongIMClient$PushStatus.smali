.class final enum Lio/rong/imlib/RongIMClient$PushStatus;
.super Ljava/lang/Enum;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongIMClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "PushStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/RongIMClient$PushStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/RongIMClient$PushStatus;

.field public static final enum STATUS_OFF:Lio/rong/imlib/RongIMClient$PushStatus;

.field public static final enum STATUS_ON:Lio/rong/imlib/RongIMClient$PushStatus;


# instance fields
.field private value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 9843
    new-instance v0, Lio/rong/imlib/RongIMClient$PushStatus;

    const/4 v1, 0x0

    const-string v2, "STATUS_ON"

    const-string v3, "1"

    invoke-direct {v0, v2, v1, v3}, Lio/rong/imlib/RongIMClient$PushStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/RongIMClient$PushStatus;->STATUS_ON:Lio/rong/imlib/RongIMClient$PushStatus;

    .line 9844
    new-instance v0, Lio/rong/imlib/RongIMClient$PushStatus;

    const/4 v2, 0x1

    const-string v3, "STATUS_OFF"

    const-string v4, "0"

    invoke-direct {v0, v3, v2, v4}, Lio/rong/imlib/RongIMClient$PushStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/RongIMClient$PushStatus;->STATUS_OFF:Lio/rong/imlib/RongIMClient$PushStatus;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/rong/imlib/RongIMClient$PushStatus;

    .line 9842
    sget-object v3, Lio/rong/imlib/RongIMClient$PushStatus;->STATUS_ON:Lio/rong/imlib/RongIMClient$PushStatus;

    aput-object v3, v0, v1

    sget-object v1, Lio/rong/imlib/RongIMClient$PushStatus;->STATUS_OFF:Lio/rong/imlib/RongIMClient$PushStatus;

    aput-object v1, v0, v2

    sput-object v0, Lio/rong/imlib/RongIMClient$PushStatus;->$VALUES:[Lio/rong/imlib/RongIMClient$PushStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 9846
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 9847
    iput-object p3, p0, Lio/rong/imlib/RongIMClient$PushStatus;->value:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/RongIMClient$PushStatus;
    .locals 1

    .line 9842
    const-class v0, Lio/rong/imlib/RongIMClient$PushStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/RongIMClient$PushStatus;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/RongIMClient$PushStatus;
    .locals 1

    .line 9842
    sget-object v0, Lio/rong/imlib/RongIMClient$PushStatus;->$VALUES:[Lio/rong/imlib/RongIMClient$PushStatus;

    invoke-virtual {v0}, [Lio/rong/imlib/RongIMClient$PushStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/RongIMClient$PushStatus;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    .line 9853
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$PushStatus;->value:Ljava/lang/String;

    return-object v0
.end method
