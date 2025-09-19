.class public final enum Lio/rong/imlib/RongIMClient$PushLanguage;
.super Ljava/lang/Enum;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongIMClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PushLanguage"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/RongIMClient$PushLanguage;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/RongIMClient$PushLanguage;

.field public static final enum EN_US:Lio/rong/imlib/RongIMClient$PushLanguage;

.field public static final enum ZH_CN:Lio/rong/imlib/RongIMClient$PushLanguage;


# instance fields
.field private msg:Ljava/lang/String;

.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 9746
    new-instance v0, Lio/rong/imlib/RongIMClient$PushLanguage;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "EN_US"

    const-string v4, "en_us"

    invoke-direct {v0, v3, v1, v2, v4}, Lio/rong/imlib/RongIMClient$PushLanguage;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/RongIMClient$PushLanguage;->EN_US:Lio/rong/imlib/RongIMClient$PushLanguage;

    .line 9752
    new-instance v0, Lio/rong/imlib/RongIMClient$PushLanguage;

    const/4 v3, 0x2

    const-string v4, "ZH_CN"

    const-string v5, "zh_cn"

    invoke-direct {v0, v4, v2, v3, v5}, Lio/rong/imlib/RongIMClient$PushLanguage;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/RongIMClient$PushLanguage;->ZH_CN:Lio/rong/imlib/RongIMClient$PushLanguage;

    new-array v0, v3, [Lio/rong/imlib/RongIMClient$PushLanguage;

    .line 9742
    sget-object v3, Lio/rong/imlib/RongIMClient$PushLanguage;->EN_US:Lio/rong/imlib/RongIMClient$PushLanguage;

    aput-object v3, v0, v1

    sget-object v1, Lio/rong/imlib/RongIMClient$PushLanguage;->ZH_CN:Lio/rong/imlib/RongIMClient$PushLanguage;

    aput-object v1, v0, v2

    sput-object v0, Lio/rong/imlib/RongIMClient$PushLanguage;->$VALUES:[Lio/rong/imlib/RongIMClient$PushLanguage;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 9764
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x2

    .line 9755
    iput p1, p0, Lio/rong/imlib/RongIMClient$PushLanguage;->value:I

    .line 9765
    iput p3, p0, Lio/rong/imlib/RongIMClient$PushLanguage;->value:I

    .line 9766
    iput-object p4, p0, Lio/rong/imlib/RongIMClient$PushLanguage;->msg:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/RongIMClient$PushLanguage;
    .locals 1

    .line 9742
    const-class v0, Lio/rong/imlib/RongIMClient$PushLanguage;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/RongIMClient$PushLanguage;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/RongIMClient$PushLanguage;
    .locals 1

    .line 9742
    sget-object v0, Lio/rong/imlib/RongIMClient$PushLanguage;->$VALUES:[Lio/rong/imlib/RongIMClient$PushLanguage;

    invoke-virtual {v0}, [Lio/rong/imlib/RongIMClient$PushLanguage;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/RongIMClient$PushLanguage;

    return-object v0
.end method


# virtual methods
.method public getMsg()Ljava/lang/String;
    .locals 1

    .line 9781
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$PushLanguage;->msg:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()I
    .locals 1

    .line 9776
    iget v0, p0, Lio/rong/imlib/RongIMClient$PushLanguage;->value:I

    return v0
.end method

.method public setValue(I)V
    .locals 0

    .line 9786
    iput p1, p0, Lio/rong/imlib/RongIMClient$PushLanguage;->value:I

    return-void
.end method
