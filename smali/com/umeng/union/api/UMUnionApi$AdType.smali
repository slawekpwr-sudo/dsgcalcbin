.class public final enum Lcom/umeng/union/api/UMUnionApi$AdType;
.super Ljava/lang/Enum;
.source "UMUnionApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/api/UMUnionApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AdType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/umeng/union/api/UMUnionApi$AdType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/umeng/union/api/UMUnionApi$AdType;

.field public static final enum BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public static final enum FEED:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public static final enum FLOATING_ICON:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public static final enum INTERSTITIAL:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public static final enum NATIVE_BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public static final enum NATIVE_LARGE_BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public static final enum NOTIFICATION:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public static final enum SPLASH:Lcom/umeng/union/api/UMUnionApi$AdType;

.field public static final enum UNDEFINE:Lcom/umeng/union/api/UMUnionApi$AdType;


# direct methods
.method public static constructor <clinit>()V
    .locals 16

    .line 1
    new-instance v0, Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v1, 0x0

    const-string v2, "NOTIFICATION"

    invoke-direct {v0, v2, v1}, Lcom/umeng/union/api/UMUnionApi$AdType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->NOTIFICATION:Lcom/umeng/union/api/UMUnionApi$AdType;

    .line 5
    new-instance v2, Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v3, 0x1

    const-string v4, "BANNER"

    invoke-direct {v2, v4, v3}, Lcom/umeng/union/api/UMUnionApi$AdType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/umeng/union/api/UMUnionApi$AdType;->BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    .line 9
    new-instance v4, Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v5, 0x2

    const-string v6, "NATIVE_BANNER"

    invoke-direct {v4, v6, v5}, Lcom/umeng/union/api/UMUnionApi$AdType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/umeng/union/api/UMUnionApi$AdType;->NATIVE_BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    .line 13
    new-instance v6, Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v7, 0x3

    const-string v8, "NATIVE_LARGE_BANNER"

    invoke-direct {v6, v8, v7}, Lcom/umeng/union/api/UMUnionApi$AdType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/umeng/union/api/UMUnionApi$AdType;->NATIVE_LARGE_BANNER:Lcom/umeng/union/api/UMUnionApi$AdType;

    .line 17
    new-instance v8, Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v9, 0x4

    const-string v10, "INTERSTITIAL"

    invoke-direct {v8, v10, v9}, Lcom/umeng/union/api/UMUnionApi$AdType;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/umeng/union/api/UMUnionApi$AdType;->INTERSTITIAL:Lcom/umeng/union/api/UMUnionApi$AdType;

    .line 21
    new-instance v10, Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v11, 0x5

    const-string v12, "FLOATING_ICON"

    invoke-direct {v10, v12, v11}, Lcom/umeng/union/api/UMUnionApi$AdType;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/umeng/union/api/UMUnionApi$AdType;->FLOATING_ICON:Lcom/umeng/union/api/UMUnionApi$AdType;

    .line 25
    new-instance v12, Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v13, 0x6

    const-string v14, "FEED"

    invoke-direct {v12, v14, v13}, Lcom/umeng/union/api/UMUnionApi$AdType;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/umeng/union/api/UMUnionApi$AdType;->FEED:Lcom/umeng/union/api/UMUnionApi$AdType;

    .line 29
    new-instance v14, Lcom/umeng/union/api/UMUnionApi$AdType;

    const/4 v15, 0x7

    const-string v13, "SPLASH"

    invoke-direct {v14, v13, v15}, Lcom/umeng/union/api/UMUnionApi$AdType;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/umeng/union/api/UMUnionApi$AdType;->SPLASH:Lcom/umeng/union/api/UMUnionApi$AdType;

    .line 33
    new-instance v13, Lcom/umeng/union/api/UMUnionApi$AdType;

    const/16 v15, 0x8

    const-string v11, "UNDEFINE"

    invoke-direct {v13, v11, v15}, Lcom/umeng/union/api/UMUnionApi$AdType;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/umeng/union/api/UMUnionApi$AdType;->UNDEFINE:Lcom/umeng/union/api/UMUnionApi$AdType;

    const/16 v11, 0x9

    new-array v11, v11, [Lcom/umeng/union/api/UMUnionApi$AdType;

    aput-object v0, v11, v1

    aput-object v2, v11, v3

    aput-object v4, v11, v5

    aput-object v6, v11, v7

    aput-object v8, v11, v9

    const/4 v0, 0x5

    aput-object v10, v11, v0

    const/4 v0, 0x6

    aput-object v12, v11, v0

    const/4 v0, 0x7

    aput-object v14, v11, v0

    aput-object v13, v11, v15

    .line 34
    sput-object v11, Lcom/umeng/union/api/UMUnionApi$AdType;->$VALUES:[Lcom/umeng/union/api/UMUnionApi$AdType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/umeng/union/api/UMUnionApi$AdType;
    .locals 1

    .line 1
    const-class v0, Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object p0
.end method

.method public static values()[Lcom/umeng/union/api/UMUnionApi$AdType;
    .locals 1

    .line 1
    sget-object v0, Lcom/umeng/union/api/UMUnionApi$AdType;->$VALUES:[Lcom/umeng/union/api/UMUnionApi$AdType;

    invoke-virtual {v0}, [Lcom/umeng/union/api/UMUnionApi$AdType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/umeng/union/api/UMUnionApi$AdType;

    return-object v0
.end method
