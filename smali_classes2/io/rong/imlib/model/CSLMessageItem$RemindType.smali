.class public final enum Lio/rong/imlib/model/CSLMessageItem$RemindType;
.super Ljava/lang/Enum;
.source "CSLMessageItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/model/CSLMessageItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RemindType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/model/CSLMessageItem$RemindType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/model/CSLMessageItem$RemindType;

.field public static final enum EMPTY:Lio/rong/imlib/model/CSLMessageItem$RemindType;

.field public static final enum OVER_LENGTH:Lio/rong/imlib/model/CSLMessageItem$RemindType;

.field public static final enum WRONG_FORMAT:Lio/rong/imlib/model/CSLMessageItem$RemindType;


# instance fields
.field private name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 97
    new-instance v0, Lio/rong/imlib/model/CSLMessageItem$RemindType;

    const/4 v1, 0x0

    const-string v2, "EMPTY"

    const-string v3, "empty"

    invoke-direct {v0, v2, v1, v3}, Lio/rong/imlib/model/CSLMessageItem$RemindType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/CSLMessageItem$RemindType;->EMPTY:Lio/rong/imlib/model/CSLMessageItem$RemindType;

    .line 98
    new-instance v0, Lio/rong/imlib/model/CSLMessageItem$RemindType;

    const/4 v2, 0x1

    const-string v3, "WRONG_FORMAT"

    const-string v4, "wrong_format"

    invoke-direct {v0, v3, v2, v4}, Lio/rong/imlib/model/CSLMessageItem$RemindType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/CSLMessageItem$RemindType;->WRONG_FORMAT:Lio/rong/imlib/model/CSLMessageItem$RemindType;

    .line 99
    new-instance v0, Lio/rong/imlib/model/CSLMessageItem$RemindType;

    const/4 v3, 0x2

    const-string v4, "OVER_LENGTH"

    const-string v5, "over_length"

    invoke-direct {v0, v4, v3, v5}, Lio/rong/imlib/model/CSLMessageItem$RemindType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/model/CSLMessageItem$RemindType;->OVER_LENGTH:Lio/rong/imlib/model/CSLMessageItem$RemindType;

    const/4 v0, 0x3

    new-array v0, v0, [Lio/rong/imlib/model/CSLMessageItem$RemindType;

    .line 96
    sget-object v4, Lio/rong/imlib/model/CSLMessageItem$RemindType;->EMPTY:Lio/rong/imlib/model/CSLMessageItem$RemindType;

    aput-object v4, v0, v1

    sget-object v1, Lio/rong/imlib/model/CSLMessageItem$RemindType;->WRONG_FORMAT:Lio/rong/imlib/model/CSLMessageItem$RemindType;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imlib/model/CSLMessageItem$RemindType;->OVER_LENGTH:Lio/rong/imlib/model/CSLMessageItem$RemindType;

    aput-object v1, v0, v3

    sput-object v0, Lio/rong/imlib/model/CSLMessageItem$RemindType;->$VALUES:[Lio/rong/imlib/model/CSLMessageItem$RemindType;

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

    .line 102
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 103
    iput-object p3, p0, Lio/rong/imlib/model/CSLMessageItem$RemindType;->name:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/model/CSLMessageItem$RemindType;
    .locals 1

    .line 96
    const-class v0, Lio/rong/imlib/model/CSLMessageItem$RemindType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/model/CSLMessageItem$RemindType;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/model/CSLMessageItem$RemindType;
    .locals 1

    .line 96
    sget-object v0, Lio/rong/imlib/model/CSLMessageItem$RemindType;->$VALUES:[Lio/rong/imlib/model/CSLMessageItem$RemindType;

    invoke-virtual {v0}, [Lio/rong/imlib/model/CSLMessageItem$RemindType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/model/CSLMessageItem$RemindType;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lio/rong/imlib/model/CSLMessageItem$RemindType;->name:Ljava/lang/String;

    return-object v0
.end method
