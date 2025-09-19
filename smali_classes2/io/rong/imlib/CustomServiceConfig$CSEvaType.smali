.class public final enum Lio/rong/imlib/CustomServiceConfig$CSEvaType;
.super Ljava/lang/Enum;
.source "CustomServiceConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/CustomServiceConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CSEvaType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/CustomServiceConfig$CSEvaType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/CustomServiceConfig$CSEvaType;

.field public static final enum EVA_SEPARATELY:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

.field public static final enum EVA_UNIFIED:Lio/rong/imlib/CustomServiceConfig$CSEvaType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 190
    new-instance v0, Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    const/4 v1, 0x0

    const-string v2, "EVA_SEPARATELY"

    invoke-direct {v0, v2, v1, v1}, Lio/rong/imlib/CustomServiceConfig$CSEvaType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->EVA_SEPARATELY:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    .line 191
    new-instance v0, Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    const/4 v2, 0x1

    const-string v3, "EVA_UNIFIED"

    invoke-direct {v0, v3, v2, v2}, Lio/rong/imlib/CustomServiceConfig$CSEvaType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->EVA_UNIFIED:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    .line 189
    sget-object v3, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->EVA_SEPARATELY:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    aput-object v3, v0, v1

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->EVA_UNIFIED:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    aput-object v1, v0, v2

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->$VALUES:[Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 195
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 196
    iput p3, p0, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/CustomServiceConfig$CSEvaType;
    .locals 1

    .line 189
    const-class v0, Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/CustomServiceConfig$CSEvaType;
    .locals 1

    .line 189
    sget-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->$VALUES:[Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    invoke-virtual {v0}, [Lio/rong/imlib/CustomServiceConfig$CSEvaType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 200
    iget v0, p0, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->value:I

    return v0
.end method
