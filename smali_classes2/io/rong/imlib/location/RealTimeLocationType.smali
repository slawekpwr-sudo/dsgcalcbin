.class public final enum Lio/rong/imlib/location/RealTimeLocationType;
.super Ljava/lang/Enum;
.source "RealTimeLocationType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/location/RealTimeLocationType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/location/RealTimeLocationType;

.field public static final enum BD09:Lio/rong/imlib/location/RealTimeLocationType;

.field public static final enum GCJ02:Lio/rong/imlib/location/RealTimeLocationType;

.field public static final enum UNKNOWN:Lio/rong/imlib/location/RealTimeLocationType;

.field public static final enum WGS84:Lio/rong/imlib/location/RealTimeLocationType;


# instance fields
.field value:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 11
    new-instance v0, Lio/rong/imlib/location/RealTimeLocationType;

    const/4 v1, 0x0

    const-string v2, "UNKNOWN"

    invoke-direct {v0, v2, v1, v1}, Lio/rong/imlib/location/RealTimeLocationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/location/RealTimeLocationType;->UNKNOWN:Lio/rong/imlib/location/RealTimeLocationType;

    .line 12
    new-instance v0, Lio/rong/imlib/location/RealTimeLocationType;

    const/4 v2, 0x1

    const-string v3, "WGS84"

    invoke-direct {v0, v3, v2, v2}, Lio/rong/imlib/location/RealTimeLocationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/location/RealTimeLocationType;->WGS84:Lio/rong/imlib/location/RealTimeLocationType;

    .line 13
    new-instance v0, Lio/rong/imlib/location/RealTimeLocationType;

    const/4 v3, 0x2

    const-string v4, "GCJ02"

    invoke-direct {v0, v4, v3, v3}, Lio/rong/imlib/location/RealTimeLocationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/location/RealTimeLocationType;->GCJ02:Lio/rong/imlib/location/RealTimeLocationType;

    .line 14
    new-instance v0, Lio/rong/imlib/location/RealTimeLocationType;

    const/4 v4, 0x3

    const-string v5, "BD09"

    invoke-direct {v0, v5, v4, v4}, Lio/rong/imlib/location/RealTimeLocationType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/location/RealTimeLocationType;->BD09:Lio/rong/imlib/location/RealTimeLocationType;

    const/4 v0, 0x4

    new-array v0, v0, [Lio/rong/imlib/location/RealTimeLocationType;

    .line 10
    sget-object v5, Lio/rong/imlib/location/RealTimeLocationType;->UNKNOWN:Lio/rong/imlib/location/RealTimeLocationType;

    aput-object v5, v0, v1

    sget-object v1, Lio/rong/imlib/location/RealTimeLocationType;->WGS84:Lio/rong/imlib/location/RealTimeLocationType;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imlib/location/RealTimeLocationType;->GCJ02:Lio/rong/imlib/location/RealTimeLocationType;

    aput-object v1, v0, v3

    sget-object v1, Lio/rong/imlib/location/RealTimeLocationType;->BD09:Lio/rong/imlib/location/RealTimeLocationType;

    aput-object v1, v0, v4

    sput-object v0, Lio/rong/imlib/location/RealTimeLocationType;->$VALUES:[Lio/rong/imlib/location/RealTimeLocationType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 18
    iput p3, p0, Lio/rong/imlib/location/RealTimeLocationType;->value:I

    return-void
.end method

.method public static valueOf(I)Lio/rong/imlib/location/RealTimeLocationType;
    .locals 5

    .line 26
    invoke-static {}, Lio/rong/imlib/location/RealTimeLocationType;->values()[Lio/rong/imlib/location/RealTimeLocationType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 27
    invoke-virtual {v3}, Lio/rong/imlib/location/RealTimeLocationType;->ordinal()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 30
    :cond_1
    sget-object p0, Lio/rong/imlib/location/RealTimeLocationType;->UNKNOWN:Lio/rong/imlib/location/RealTimeLocationType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocationType;
    .locals 1

    .line 10
    const-class v0, Lio/rong/imlib/location/RealTimeLocationType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/location/RealTimeLocationType;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/location/RealTimeLocationType;
    .locals 1

    .line 10
    sget-object v0, Lio/rong/imlib/location/RealTimeLocationType;->$VALUES:[Lio/rong/imlib/location/RealTimeLocationType;

    invoke-virtual {v0}, [Lio/rong/imlib/location/RealTimeLocationType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/location/RealTimeLocationType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 22
    iget v0, p0, Lio/rong/imlib/location/RealTimeLocationType;->value:I

    return v0
.end method
