.class public final enum Lio/rong/imkit/InputBar$Style;
.super Ljava/lang/Enum;
.source "InputBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/InputBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Style"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imkit/InputBar$Style;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imkit/InputBar$Style;

.field public static final enum STYLE_CONTAINER:Lio/rong/imkit/InputBar$Style;

.field public static final enum STYLE_CONTAINER_EXTENSION:Lio/rong/imkit/InputBar$Style;

.field public static final enum STYLE_EXTENSION_CONTAINER:Lio/rong/imkit/InputBar$Style;

.field public static final enum STYLE_SWITCH_CONTAINER:Lio/rong/imkit/InputBar$Style;

.field public static final enum STYLE_SWITCH_CONTAINER_EXTENSION:Lio/rong/imkit/InputBar$Style;


# instance fields
.field v:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 11
    new-instance v0, Lio/rong/imkit/InputBar$Style;

    const/4 v1, 0x0

    const-string v2, "STYLE_SWITCH_CONTAINER_EXTENSION"

    const/16 v3, 0x123

    invoke-direct {v0, v2, v1, v3}, Lio/rong/imkit/InputBar$Style;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imkit/InputBar$Style;->STYLE_SWITCH_CONTAINER_EXTENSION:Lio/rong/imkit/InputBar$Style;

    .line 15
    new-instance v0, Lio/rong/imkit/InputBar$Style;

    const/4 v2, 0x1

    const-string v3, "STYLE_SWITCH_CONTAINER"

    const/16 v4, 0x120

    invoke-direct {v0, v3, v2, v4}, Lio/rong/imkit/InputBar$Style;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imkit/InputBar$Style;->STYLE_SWITCH_CONTAINER:Lio/rong/imkit/InputBar$Style;

    .line 19
    new-instance v0, Lio/rong/imkit/InputBar$Style;

    const/4 v3, 0x2

    const-string v4, "STYLE_CONTAINER_EXTENSION"

    const/16 v5, 0x23

    invoke-direct {v0, v4, v3, v5}, Lio/rong/imkit/InputBar$Style;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imkit/InputBar$Style;->STYLE_CONTAINER_EXTENSION:Lio/rong/imkit/InputBar$Style;

    .line 23
    new-instance v0, Lio/rong/imkit/InputBar$Style;

    const/4 v4, 0x3

    const-string v5, "STYLE_EXTENSION_CONTAINER"

    const/16 v6, 0x320

    invoke-direct {v0, v5, v4, v6}, Lio/rong/imkit/InputBar$Style;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imkit/InputBar$Style;->STYLE_EXTENSION_CONTAINER:Lio/rong/imkit/InputBar$Style;

    .line 27
    new-instance v0, Lio/rong/imkit/InputBar$Style;

    const/4 v5, 0x4

    const-string v6, "STYLE_CONTAINER"

    const/16 v7, 0x20

    invoke-direct {v0, v6, v5, v7}, Lio/rong/imkit/InputBar$Style;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lio/rong/imkit/InputBar$Style;->STYLE_CONTAINER:Lio/rong/imkit/InputBar$Style;

    const/4 v0, 0x5

    new-array v0, v0, [Lio/rong/imkit/InputBar$Style;

    .line 7
    sget-object v6, Lio/rong/imkit/InputBar$Style;->STYLE_SWITCH_CONTAINER_EXTENSION:Lio/rong/imkit/InputBar$Style;

    aput-object v6, v0, v1

    sget-object v1, Lio/rong/imkit/InputBar$Style;->STYLE_SWITCH_CONTAINER:Lio/rong/imkit/InputBar$Style;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imkit/InputBar$Style;->STYLE_CONTAINER_EXTENSION:Lio/rong/imkit/InputBar$Style;

    aput-object v1, v0, v3

    sget-object v1, Lio/rong/imkit/InputBar$Style;->STYLE_EXTENSION_CONTAINER:Lio/rong/imkit/InputBar$Style;

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/imkit/InputBar$Style;->STYLE_CONTAINER:Lio/rong/imkit/InputBar$Style;

    aput-object v1, v0, v5

    sput-object v0, Lio/rong/imkit/InputBar$Style;->$VALUES:[Lio/rong/imkit/InputBar$Style;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 32
    iput p3, p0, Lio/rong/imkit/InputBar$Style;->v:I

    return-void
.end method

.method public static getStyle(I)Lio/rong/imkit/InputBar$Style;
    .locals 5

    .line 37
    invoke-static {}, Lio/rong/imkit/InputBar$Style;->values()[Lio/rong/imkit/InputBar$Style;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 38
    iget v4, v3, Lio/rong/imkit/InputBar$Style;->v:I

    if-ne v4, p0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_1
    return-object v3
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imkit/InputBar$Style;
    .locals 1

    .line 7
    const-class v0, Lio/rong/imkit/InputBar$Style;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imkit/InputBar$Style;

    return-object p0
.end method

.method public static values()[Lio/rong/imkit/InputBar$Style;
    .locals 1

    .line 7
    sget-object v0, Lio/rong/imkit/InputBar$Style;->$VALUES:[Lio/rong/imkit/InputBar$Style;

    invoke-virtual {v0}, [Lio/rong/imkit/InputBar$Style;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imkit/InputBar$Style;

    return-object v0
.end method
