.class public final enum Lio/rong/imlib/NativeClient$BlacklistStatus;
.super Ljava/lang/Enum;
.source "NativeClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/NativeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BlacklistStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/NativeClient$BlacklistStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/NativeClient$BlacklistStatus;

.field public static final enum EXIT_BLACK_LIST:Lio/rong/imlib/NativeClient$BlacklistStatus;

.field public static final enum NOT_EXIT_BLACK_LIST:Lio/rong/imlib/NativeClient$BlacklistStatus;


# instance fields
.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 3003
    new-instance v0, Lio/rong/imlib/NativeClient$BlacklistStatus;

    const/4 v1, 0x0

    const-string v2, "EXIT_BLACK_LIST"

    invoke-direct {v0, v2, v1, v1}, Lio/rong/imlib/NativeClient$BlacklistStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/NativeClient$BlacklistStatus;->EXIT_BLACK_LIST:Lio/rong/imlib/NativeClient$BlacklistStatus;

    .line 3008
    new-instance v0, Lio/rong/imlib/NativeClient$BlacklistStatus;

    const/4 v2, 0x1

    const-string v3, "NOT_EXIT_BLACK_LIST"

    invoke-direct {v0, v3, v2, v2}, Lio/rong/imlib/NativeClient$BlacklistStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imlib/NativeClient$BlacklistStatus;->NOT_EXIT_BLACK_LIST:Lio/rong/imlib/NativeClient$BlacklistStatus;

    const/4 v0, 0x2

    new-array v0, v0, [Lio/rong/imlib/NativeClient$BlacklistStatus;

    .line 2998
    sget-object v3, Lio/rong/imlib/NativeClient$BlacklistStatus;->EXIT_BLACK_LIST:Lio/rong/imlib/NativeClient$BlacklistStatus;

    aput-object v3, v0, v1

    sget-object v1, Lio/rong/imlib/NativeClient$BlacklistStatus;->NOT_EXIT_BLACK_LIST:Lio/rong/imlib/NativeClient$BlacklistStatus;

    aput-object v1, v0, v2

    sput-object v0, Lio/rong/imlib/NativeClient$BlacklistStatus;->$VALUES:[Lio/rong/imlib/NativeClient$BlacklistStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 3018
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x1

    .line 3011
    iput p1, p0, Lio/rong/imlib/NativeClient$BlacklistStatus;->value:I

    .line 3019
    iput p3, p0, Lio/rong/imlib/NativeClient$BlacklistStatus;->value:I

    return-void
.end method

.method public static setValue(I)Lio/rong/imlib/NativeClient$BlacklistStatus;
    .locals 5

    .line 3038
    invoke-static {}, Lio/rong/imlib/NativeClient$BlacklistStatus;->values()[Lio/rong/imlib/NativeClient$BlacklistStatus;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 3039
    invoke-virtual {v3}, Lio/rong/imlib/NativeClient$BlacklistStatus;->getValue()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3043
    :cond_1
    sget-object p0, Lio/rong/imlib/NativeClient$BlacklistStatus;->NOT_EXIT_BLACK_LIST:Lio/rong/imlib/NativeClient$BlacklistStatus;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/NativeClient$BlacklistStatus;
    .locals 1

    .line 2998
    const-class v0, Lio/rong/imlib/NativeClient$BlacklistStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/NativeClient$BlacklistStatus;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/NativeClient$BlacklistStatus;
    .locals 1

    .line 2998
    sget-object v0, Lio/rong/imlib/NativeClient$BlacklistStatus;->$VALUES:[Lio/rong/imlib/NativeClient$BlacklistStatus;

    invoke-virtual {v0}, [Lio/rong/imlib/NativeClient$BlacklistStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/NativeClient$BlacklistStatus;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    .line 3028
    iget v0, p0, Lio/rong/imlib/NativeClient$BlacklistStatus;->value:I

    return v0
.end method
