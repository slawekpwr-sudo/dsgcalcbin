.class public final enum Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;
.super Ljava/lang/Enum;
.source "CustomServiceConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/CustomServiceConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CSEvaEntryPoint"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

.field public static final enum EVA_END:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

.field public static final enum EVA_EXTENSION:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

.field public static final enum EVA_LEAVE:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

.field public static final enum EVA_NONE:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 164
    new-instance v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    const/4 v1, 0x0

    const-string v2, "EVA_LEAVE"

    invoke-direct {v0, v2, v1, v1}, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_LEAVE:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    .line 165
    new-instance v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    const/4 v2, 0x1

    const-string v3, "EVA_EXTENSION"

    invoke-direct {v0, v3, v2, v2}, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_EXTENSION:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    .line 166
    new-instance v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    const/4 v3, 0x2

    const-string v4, "EVA_NONE"

    invoke-direct {v0, v4, v3, v3}, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_NONE:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    .line 167
    new-instance v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    const/4 v4, 0x3

    const-string v5, "EVA_END"

    invoke-direct {v0, v5, v4, v4}, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_END:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    const/4 v0, 0x4

    new-array v0, v0, [Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    .line 163
    sget-object v5, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_LEAVE:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    aput-object v5, v0, v1

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_EXTENSION:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_NONE:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    aput-object v1, v0, v3

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_END:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    aput-object v1, v0, v4

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->$VALUES:[Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 171
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 172
    iput p3, p0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->value:I

    return-void
.end method

.method public static valueOf(I)Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;
    .locals 5

    .line 180
    invoke-static {}, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->values()[Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 181
    invoke-virtual {v3}, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->getValue()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 185
    :cond_1
    sget-object p0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->EVA_LEAVE:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;
    .locals 1

    .line 163
    const-class v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;
    .locals 1

    .line 163
    sget-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->$VALUES:[Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    invoke-virtual {v0}, [Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 176
    iget v0, p0, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->value:I

    return v0
.end method
