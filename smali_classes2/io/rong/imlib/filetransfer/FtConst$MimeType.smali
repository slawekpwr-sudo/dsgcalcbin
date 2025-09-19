.class public final enum Lio/rong/imlib/filetransfer/FtConst$MimeType;
.super Ljava/lang/Enum;
.source "FtConst.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/filetransfer/FtConst;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MimeType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/rong/imlib/filetransfer/FtConst$MimeType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/rong/imlib/filetransfer/FtConst$MimeType;

.field public static final enum FILE_AUDIO:Lio/rong/imlib/filetransfer/FtConst$MimeType;

.field public static final enum FILE_IMAGE:Lio/rong/imlib/filetransfer/FtConst$MimeType;

.field public static final enum FILE_SIGHT:Lio/rong/imlib/filetransfer/FtConst$MimeType;

.field public static final enum FILE_TEXT_PLAIN:Lio/rong/imlib/filetransfer/FtConst$MimeType;

.field public static final enum FILE_VIDEO:Lio/rong/imlib/filetransfer/FtConst$MimeType;

.field public static final enum NONE:Lio/rong/imlib/filetransfer/FtConst$MimeType;


# instance fields
.field private name:Ljava/lang/String;

.field private value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 9
    new-instance v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;

    const/4 v1, 0x0

    const-string v2, "NONE"

    const-string v3, "none"

    invoke-direct {v0, v2, v1, v1, v3}, Lio/rong/imlib/filetransfer/FtConst$MimeType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->NONE:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 10
    new-instance v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;

    const/4 v2, 0x1

    const-string v3, "FILE_IMAGE"

    const-string v4, "image_jpeg"

    invoke-direct {v0, v3, v2, v2, v4}, Lio/rong/imlib/filetransfer/FtConst$MimeType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->FILE_IMAGE:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 11
    new-instance v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;

    const/4 v3, 0x2

    const-string v4, "FILE_AUDIO"

    const-string v5, "audio_amr"

    invoke-direct {v0, v4, v3, v3, v5}, Lio/rong/imlib/filetransfer/FtConst$MimeType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->FILE_AUDIO:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 12
    new-instance v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;

    const/4 v4, 0x3

    const-string v5, "FILE_VIDEO"

    const-string v6, "video_3gpp"

    invoke-direct {v0, v5, v4, v4, v6}, Lio/rong/imlib/filetransfer/FtConst$MimeType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->FILE_VIDEO:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 13
    new-instance v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;

    const/4 v5, 0x4

    const-string v6, "FILE_TEXT_PLAIN"

    const-string v7, "text_plain"

    invoke-direct {v0, v6, v5, v5, v7}, Lio/rong/imlib/filetransfer/FtConst$MimeType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->FILE_TEXT_PLAIN:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 14
    new-instance v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;

    const/4 v6, 0x5

    const-string v7, "FILE_SIGHT"

    const-string v8, "sight"

    invoke-direct {v0, v7, v6, v6, v8}, Lio/rong/imlib/filetransfer/FtConst$MimeType;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->FILE_SIGHT:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    const/4 v0, 0x6

    new-array v0, v0, [Lio/rong/imlib/filetransfer/FtConst$MimeType;

    .line 7
    sget-object v7, Lio/rong/imlib/filetransfer/FtConst$MimeType;->NONE:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    aput-object v7, v0, v1

    sget-object v1, Lio/rong/imlib/filetransfer/FtConst$MimeType;->FILE_IMAGE:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    aput-object v1, v0, v2

    sget-object v1, Lio/rong/imlib/filetransfer/FtConst$MimeType;->FILE_AUDIO:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    aput-object v1, v0, v3

    sget-object v1, Lio/rong/imlib/filetransfer/FtConst$MimeType;->FILE_VIDEO:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    aput-object v1, v0, v4

    sget-object v1, Lio/rong/imlib/filetransfer/FtConst$MimeType;->FILE_TEXT_PLAIN:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    aput-object v1, v0, v5

    sget-object v1, Lio/rong/imlib/filetransfer/FtConst$MimeType;->FILE_SIGHT:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    aput-object v1, v0, v6

    sput-object v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->$VALUES:[Lio/rong/imlib/filetransfer/FtConst$MimeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x1

    .line 16
    iput p1, p0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->value:I

    const-string p1, ""

    .line 17
    iput-object p1, p0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->name:Ljava/lang/String;

    .line 20
    iput p3, p0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->value:I

    .line 21
    iput-object p4, p0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->name:Ljava/lang/String;

    return-void
.end method

.method public static setValue(I)Lio/rong/imlib/filetransfer/FtConst$MimeType;
    .locals 5

    .line 33
    invoke-static {}, Lio/rong/imlib/filetransfer/FtConst$MimeType;->values()[Lio/rong/imlib/filetransfer/FtConst$MimeType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 34
    invoke-virtual {v3}, Lio/rong/imlib/filetransfer/FtConst$MimeType;->getValue()I

    move-result v4

    if-ne p0, v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 38
    :cond_1
    sget-object p0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->NONE:Lio/rong/imlib/filetransfer/FtConst$MimeType;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/rong/imlib/filetransfer/FtConst$MimeType;
    .locals 1

    .line 7
    const-class v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/rong/imlib/filetransfer/FtConst$MimeType;

    return-object p0
.end method

.method public static values()[Lio/rong/imlib/filetransfer/FtConst$MimeType;
    .locals 1

    .line 7
    sget-object v0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->$VALUES:[Lio/rong/imlib/filetransfer/FtConst$MimeType;

    invoke-virtual {v0}, [Lio/rong/imlib/filetransfer/FtConst$MimeType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/rong/imlib/filetransfer/FtConst$MimeType;

    return-object v0
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()I
    .locals 1

    .line 25
    iget v0, p0, Lio/rong/imlib/filetransfer/FtConst$MimeType;->value:I

    return v0
.end method
