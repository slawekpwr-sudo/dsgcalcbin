.class public final enum Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;
.super Ljava/lang/Enum;
.source "CustomServiceConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/CustomServiceConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CSEvaSolveStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

.field public static final enum RESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

.field public static final enum RESOLVING:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

.field public static final enum UNRESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;


# instance fields
.field public value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 124
    new-instance v0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    const/4 v1, 0x0

    const-string v2, "UNRESOLVED"

    invoke-direct {v0, v2, v1, v1}, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->UNRESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    .line 125
    new-instance v0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    const/4 v2, 0x1

    const-string v3, "RESOLVED"

    invoke-direct {v0, v3, v2, v2}, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->RESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    .line 126
    new-instance v0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    const/4 v3, 0x2

    const-string v4, "RESOLVING"

    invoke-direct {v0, v4, v3, v3}, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->RESOLVING:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    const/4 v0, 0x3

    new-array v0, v0, [Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    .line 123
    sget-object v4, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->UNRESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    aput-object v4, v0, v1

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->RESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->RESOLVING:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    aput-object v1, v0, v3

    sput-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->$VALUES:[Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 130
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 131
    iput p3, p0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->value:I

    return-void
.end method

.method public static valueOf(I)Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;
    .locals 5

    .line 139
    invoke-static {}, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->values()[Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 140
    invoke-virtual {v3}, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->getValue()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 144
    :cond_1
    sget-object p0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->UNRESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;
    .locals 1

    .line 123
    const-class v0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;
    .locals 1

    .line 123
    sget-object v0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->$VALUES:[Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    invoke-virtual {v0}, [Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 135
    iget v0, p0, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->value:I

    return v0
.end method
