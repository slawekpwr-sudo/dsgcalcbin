.class public final enum Lcom/umeng/union/UMAdStyle;
.super Ljava/lang/Enum;
.source "UMAdStyle.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/umeng/union/UMAdStyle;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/umeng/union/UMAdStyle;

.field public static final enum b:Lcom/umeng/union/UMAdStyle;

.field public static final enum c:Lcom/umeng/union/UMAdStyle;

.field public static final enum d:Lcom/umeng/union/UMAdStyle;

.field private static final synthetic e:[Lcom/umeng/union/UMAdStyle;


# direct methods
.method public static constructor <clinit>()V
    .locals 9

    .line 1
    new-instance v0, Lcom/umeng/union/UMAdStyle;

    const/4 v1, 0x0

    const-string v2, "IMAGE"

    invoke-direct {v0, v2, v1}, Lcom/umeng/union/UMAdStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/umeng/union/UMAdStyle;->a:Lcom/umeng/union/UMAdStyle;

    new-instance v2, Lcom/umeng/union/UMAdStyle;

    const/4 v3, 0x1

    const-string v4, "TEXT"

    invoke-direct {v2, v4, v3}, Lcom/umeng/union/UMAdStyle;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/umeng/union/UMAdStyle;->b:Lcom/umeng/union/UMAdStyle;

    new-instance v4, Lcom/umeng/union/UMAdStyle;

    const/4 v5, 0x2

    const-string v6, "TEXT_IMAGE"

    invoke-direct {v4, v6, v5}, Lcom/umeng/union/UMAdStyle;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/umeng/union/UMAdStyle;->c:Lcom/umeng/union/UMAdStyle;

    new-instance v6, Lcom/umeng/union/UMAdStyle;

    const/4 v7, 0x3

    const-string v8, "TEXT_ICON"

    invoke-direct {v6, v8, v7}, Lcom/umeng/union/UMAdStyle;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/umeng/union/UMAdStyle;->d:Lcom/umeng/union/UMAdStyle;

    const/4 v8, 0x4

    new-array v8, v8, [Lcom/umeng/union/UMAdStyle;

    aput-object v0, v8, v1

    aput-object v2, v8, v3

    aput-object v4, v8, v5

    aput-object v6, v8, v7

    .line 2
    sput-object v8, Lcom/umeng/union/UMAdStyle;->e:[Lcom/umeng/union/UMAdStyle;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static a(I)Lcom/umeng/union/UMAdStyle;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1
    :cond_0
    sget-object p0, Lcom/umeng/union/UMAdStyle;->d:Lcom/umeng/union/UMAdStyle;

    return-object p0

    .line 2
    :cond_1
    sget-object p0, Lcom/umeng/union/UMAdStyle;->c:Lcom/umeng/union/UMAdStyle;

    return-object p0

    .line 3
    :cond_2
    sget-object p0, Lcom/umeng/union/UMAdStyle;->b:Lcom/umeng/union/UMAdStyle;

    return-object p0

    .line 4
    :cond_3
    sget-object p0, Lcom/umeng/union/UMAdStyle;->a:Lcom/umeng/union/UMAdStyle;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/umeng/union/UMAdStyle;
    .locals 1

    .line 1
    const-class v0, Lcom/umeng/union/UMAdStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/umeng/union/UMAdStyle;

    return-object p0
.end method

.method public static values()[Lcom/umeng/union/UMAdStyle;
    .locals 1

    .line 1
    sget-object v0, Lcom/umeng/union/UMAdStyle;->e:[Lcom/umeng/union/UMAdStyle;

    invoke-virtual {v0}, [Lcom/umeng/union/UMAdStyle;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/umeng/union/UMAdStyle;

    return-object v0
.end method


# virtual methods
.method public a()Z
    .locals 1

    .line 5
    sget-object v0, Lcom/umeng/union/UMAdStyle;->b:Lcom/umeng/union/UMAdStyle;

    if-eq p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
