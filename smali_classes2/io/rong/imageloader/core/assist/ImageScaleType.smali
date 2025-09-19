.class public final enum Lio/rong/imageloader/core/assist/ImageScaleType;
.super Ljava/lang/Enum;
.source "ImageScaleType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imageloader/core/assist/ImageScaleType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imageloader/core/assist/ImageScaleType;

.field public static final enum EXACTLY:Lio/rong/imageloader/core/assist/ImageScaleType;

.field public static final enum EXACTLY_STRETCHED:Lio/rong/imageloader/core/assist/ImageScaleType;

.field public static final enum IN_SAMPLE_INT:Lio/rong/imageloader/core/assist/ImageScaleType;

.field public static final enum IN_SAMPLE_POWER_OF_2:Lio/rong/imageloader/core/assist/ImageScaleType;

.field public static final enum NONE:Lio/rong/imageloader/core/assist/ImageScaleType;

.field public static final enum NONE_SAFE:Lio/rong/imageloader/core/assist/ImageScaleType;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 26
    new-instance v0, Lio/rong/imageloader/core/assist/ImageScaleType;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1}, Lio/rong/imageloader/core/assist/ImageScaleType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imageloader/core/assist/ImageScaleType;->NONE:Lio/rong/imageloader/core/assist/ImageScaleType;

    .line 35
    new-instance v0, Lio/rong/imageloader/core/assist/ImageScaleType;

    const/4 v2, 0x1

    const-string v3, "NONE_SAFE"

    invoke-direct {v0, v3, v2}, Lio/rong/imageloader/core/assist/ImageScaleType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imageloader/core/assist/ImageScaleType;->NONE_SAFE:Lio/rong/imageloader/core/assist/ImageScaleType;

    .line 43
    new-instance v0, Lio/rong/imageloader/core/assist/ImageScaleType;

    const/4 v3, 0x2

    const-string v4, "IN_SAMPLE_POWER_OF_2"

    invoke-direct {v0, v4, v3}, Lio/rong/imageloader/core/assist/ImageScaleType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imageloader/core/assist/ImageScaleType;->IN_SAMPLE_POWER_OF_2:Lio/rong/imageloader/core/assist/ImageScaleType;

    .line 50
    new-instance v0, Lio/rong/imageloader/core/assist/ImageScaleType;

    const/4 v4, 0x3

    const-string v5, "IN_SAMPLE_INT"

    invoke-direct {v0, v5, v4}, Lio/rong/imageloader/core/assist/ImageScaleType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imageloader/core/assist/ImageScaleType;->IN_SAMPLE_INT:Lio/rong/imageloader/core/assist/ImageScaleType;

    .line 63
    new-instance v0, Lio/rong/imageloader/core/assist/ImageScaleType;

    const/4 v5, 0x4

    const-string v6, "EXACTLY"

    invoke-direct {v0, v6, v5}, Lio/rong/imageloader/core/assist/ImageScaleType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imageloader/core/assist/ImageScaleType;->EXACTLY:Lio/rong/imageloader/core/assist/ImageScaleType;

    .line 77
    new-instance v0, Lio/rong/imageloader/core/assist/ImageScaleType;

    const/4 v6, 0x5

    const-string v7, "EXACTLY_STRETCHED"

    invoke-direct {v0, v7, v6}, Lio/rong/imageloader/core/assist/ImageScaleType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/rong/imageloader/core/assist/ImageScaleType;->EXACTLY_STRETCHED:Lio/rong/imageloader/core/assist/ImageScaleType;

    const/4 v0, 0x6

    new-array v0, v0, [Lio/rong/imageloader/core/assist/ImageScaleType;

    .line 24
    sget-object v7, Lio/rong/imageloader/core/assist/ImageScaleType;->NONE:Lio/rong/imageloader/core/assist/ImageScaleType;

    aput-object v7, v0, v1

    sget-object v1, Lio/rong/imageloader/core/assist/ImageScaleType;->NONE_SAFE:Lio/rong/imageloader/core/assist/ImageScaleType;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imageloader/core/assist/ImageScaleType;->IN_SAMPLE_POWER_OF_2:Lio/rong/imageloader/core/assist/ImageScaleType;

    aput-object v1, v0, v3

    sget-object v1, Lio/rong/imageloader/core/assist/ImageScaleType;->IN_SAMPLE_INT:Lio/rong/imageloader/core/assist/ImageScaleType;

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/imageloader/core/assist/ImageScaleType;->EXACTLY:Lio/rong/imageloader/core/assist/ImageScaleType;

    aput-object v1, v0, v5

    sget-object v1, Lio/rong/imageloader/core/assist/ImageScaleType;->EXACTLY_STRETCHED:Lio/rong/imageloader/core/assist/ImageScaleType;

    aput-object v1, v0, v6

    sput-object v0, Lio/rong/imageloader/core/assist/ImageScaleType;->$VALUES:[Lio/rong/imageloader/core/assist/ImageScaleType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imageloader/core/assist/ImageScaleType;
    .locals 1

    .line 24
    const-class v0, Lio/rong/imageloader/core/assist/ImageScaleType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imageloader/core/assist/ImageScaleType;

    return-object p0
.end method

.method public static values()[Lio/rong/imageloader/core/assist/ImageScaleType;
    .locals 1

    .line 24
    sget-object v0, Lio/rong/imageloader/core/assist/ImageScaleType;->$VALUES:[Lio/rong/imageloader/core/assist/ImageScaleType;

    invoke-virtual {v0}, [Lio/rong/imageloader/core/assist/ImageScaleType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imageloader/core/assist/ImageScaleType;

    return-object v0
.end method
