.class public final enum Lio/rong/imlib/model/MentionedInfo$MentionedType;
.super Ljava/lang/Enum;
.source "MentionedInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/model/MentionedInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MentionedType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/model/MentionedInfo$MentionedType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/model/MentionedInfo$MentionedType;

.field public static final enum ALL:Lio/rong/imlib/model/MentionedInfo$MentionedType;

.field public static final enum NONE:Lio/rong/imlib/model/MentionedInfo$MentionedType;

.field public static final enum PART:Lio/rong/imlib/model/MentionedInfo$MentionedType;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 98
    new-instance v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1, v1}, Lio/rong/imlib/model/MentionedInfo$MentionedType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;->NONE:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    .line 99
    new-instance v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;

    const/4 v2, 0x1

    const-string v3, "ALL"

    invoke-direct {v0, v3, v2, v2}, Lio/rong/imlib/model/MentionedInfo$MentionedType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;->ALL:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    .line 100
    new-instance v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;

    const/4 v3, 0x2

    const-string v4, "PART"

    invoke-direct {v0, v4, v3, v3}, Lio/rong/imlib/model/MentionedInfo$MentionedType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;->PART:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    const/4 v0, 0x3

    new-array v0, v0, [Lio/rong/imlib/model/MentionedInfo$MentionedType;

    .line 97
    sget-object v4, Lio/rong/imlib/model/MentionedInfo$MentionedType;->NONE:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    aput-object v4, v0, v1

    sget-object v1, Lio/rong/imlib/model/MentionedInfo$MentionedType;->ALL:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imlib/model/MentionedInfo$MentionedType;->PART:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    aput-object v1, v0, v3

    sput-object v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;->$VALUES:[Lio/rong/imlib/model/MentionedInfo$MentionedType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 104
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 105
    iput p3, p0, Lio/rong/imlib/model/MentionedInfo$MentionedType;->value:I

    return-void
.end method

.method public static valueOf(I)Lio/rong/imlib/model/MentionedInfo$MentionedType;
    .locals 5

    .line 113
    invoke-static {}, Lio/rong/imlib/model/MentionedInfo$MentionedType;->values()[Lio/rong/imlib/model/MentionedInfo$MentionedType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 114
    invoke-virtual {v3}, Lio/rong/imlib/model/MentionedInfo$MentionedType;->getValue()I

    move-result v4

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 117
    :cond_1
    sget-object p0, Lio/rong/imlib/model/MentionedInfo$MentionedType;->NONE:Lio/rong/imlib/model/MentionedInfo$MentionedType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/model/MentionedInfo$MentionedType;
    .locals 1

    .line 97
    const-class v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/model/MentionedInfo$MentionedType;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/model/MentionedInfo$MentionedType;
    .locals 1

    .line 97
    sget-object v0, Lio/rong/imlib/model/MentionedInfo$MentionedType;->$VALUES:[Lio/rong/imlib/model/MentionedInfo$MentionedType;

    invoke-virtual {v0}, [Lio/rong/imlib/model/MentionedInfo$MentionedType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/model/MentionedInfo$MentionedType;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 109
    iget v0, p0, Lio/rong/imlib/model/MentionedInfo$MentionedType;->value:I

    return v0
.end method
