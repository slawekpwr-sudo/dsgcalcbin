.class Lorg/apache/tools/ant/taskdefs/AntStructure$DTDPrinter;
.super Ljava/lang/Object;
.source "AntStructure.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/AntStructure$StructurePrinter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/AntStructure;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DTDPrinter"
.end annotation


# static fields
.field private static final BOOLEAN:Ljava/lang/String; = "%boolean;"

.field private static final TASKS:Ljava/lang/String; = "%tasks;"

.field private static final TYPES:Ljava/lang/String; = "%types;"


# instance fields
.field private visited:Ljava/util/Hashtable;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/AntStructure$DTDPrinter;->visited:Ljava/util/Hashtable;

    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/tools/ant/taskdefs/AntStructure$1;)V
    .locals 0

    .line 174
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/AntStructure$DTDPrinter;-><init>()V

    return-void
.end method

.method public static final areNmtokens([Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 440
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 441
    aget-object v2, p0, v1

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/AntStructure$DTDPrinter;->isNmtoken(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static final isNmtoken(Ljava/lang/String;)Z
    .locals 5

    .line 419
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 421
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 423
    invoke-static {v3}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v4

    if-nez v4, :cond_0

    const/16 v4, 0x2e

    if-eq v3, v4, :cond_0

    const/16 v4, 0x2d

    if-eq v3, v4, :cond_0

    const/16 v4, 0x5f

    if-eq v3, v4, :cond_0

    const/16 v4, 0x3a

    if-eq v3, v4, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private printHead(Ljava/io/PrintWriter;Ljava/util/Enumeration;Ljava/util/Enumeration;)V
    .locals 5

    const-string v0, "<?xml version=\"1.0\" encoding=\"UTF-8\" ?>"

    .line 199
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v0, "<!ENTITY % boolean \"(true|false|on|off|yes|no)\">"

    .line 200
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v0, "<!ENTITY % tasks \""

    .line 201
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const/4 v0, 0x1

    const/4 v1, 0x1

    .line 203
    :goto_0
    invoke-interface {p2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    const/4 v3, 0x0

    const-string v4, " | "

    if-eqz v2, :cond_1

    .line 204
    invoke-interface {p2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v1, :cond_0

    .line 206
    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 210
    :goto_1
    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p2, "\">"

    .line 212
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "<!ENTITY % types \""

    .line 213
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 215
    :goto_2
    invoke-interface {p3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 216
    invoke-interface {p3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v0, :cond_2

    .line 218
    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_3

    :cond_2
    const/4 v0, 0x0

    .line 222
    :goto_3
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_2

    .line 224
    :cond_3
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p2, ""

    .line 226
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p3, "<!ELEMENT project (target | "

    .line 228
    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p3, "%tasks;"

    .line 229
    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 230
    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p3, "%types;"

    .line 231
    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p3, ")*>"

    .line 232
    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p3, "<!ATTLIST project"

    .line 233
    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p3, "          name    CDATA #IMPLIED"

    .line 234
    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p3, "          default CDATA #IMPLIED"

    .line 235
    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string p3, "          basedir CDATA #IMPLIED>"

    .line 236
    invoke-virtual {p1, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 237
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public printElementDecl(Ljava/io/PrintWriter;Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/Class;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    .line 267
    iget-object v5, v0, Lorg/apache/tools/ant/taskdefs/AntStructure$DTDPrinter;->visited:Ljava/util/Hashtable;

    invoke-virtual {v5, v3}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-void

    .line 270
    :cond_0
    iget-object v5, v0, Lorg/apache/tools/ant/taskdefs/AntStructure$DTDPrinter;->visited:Ljava/util/Hashtable;

    const-string v6, ""

    invoke-virtual {v5, v3, v6}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    :try_start_0
    invoke-static {v2, v4}, Lorg/apache/tools/ant/IntrospectionHelper;->getHelper(Lorg/apache/tools/ant/Project;Ljava/lang/Class;)Lorg/apache/tools/ant/IntrospectionHelper;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 284
    new-instance v6, Ljava/lang/StringBuffer;

    const-string v7, "<!ELEMENT "

    invoke-direct {v6, v7}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 285
    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 287
    sget-object v8, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$types$Reference:Ljava/lang/Class;

    const-string v9, "org.apache.tools.ant.types.Reference"

    if-nez v8, :cond_1

    invoke-static {v9}, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    sput-object v8, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$types$Reference:Ljava/lang/Class;

    goto :goto_0

    :cond_1
    sget-object v8, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$types$Reference:Ljava/lang/Class;

    :goto_0
    invoke-virtual {v8, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v10, "          id ID #IMPLIED"

    const-string v11, "<!ATTLIST "

    const-string v12, ">"

    if-eqz v8, :cond_2

    const-string v2, "EMPTY>"

    .line 288
    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {}, Lorg/apache/tools/ant/taskdefs/AntStructure;->access$100()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 289
    invoke-virtual {v6, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 290
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/AntStructure;->access$100()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 291
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/AntStructure;->access$100()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "          refid IDREF #IMPLIED"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 292
    invoke-virtual {v6, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {}, Lorg/apache/tools/ant/taskdefs/AntStructure;->access$100()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 293
    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    return-void

    .line 297
    :cond_2
    new-instance v8, Ljava/util/Vector;

    invoke-direct {v8}, Ljava/util/Vector;-><init>()V

    .line 298
    invoke-virtual {v5}, Lorg/apache/tools/ant/IntrospectionHelper;->supportsCharacters()Z

    move-result v13

    const-string v14, "#PCDATA"

    if-eqz v13, :cond_3

    .line 299
    invoke-virtual {v8, v14}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 302
    :cond_3
    sget-object v13, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$TaskContainer:Ljava/lang/Class;

    if-nez v13, :cond_4

    const-string v13, "org.apache.tools.ant.TaskContainer"

    invoke-static {v13}, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    sput-object v13, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$TaskContainer:Ljava/lang/Class;

    goto :goto_1

    :cond_4
    sget-object v13, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$TaskContainer:Ljava/lang/Class;

    :goto_1
    invoke-virtual {v13, v4}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    const-string v13, "%tasks;"

    if-eqz v4, :cond_5

    .line 303
    invoke-virtual {v8, v13}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 306
    :cond_5
    invoke-virtual {v5}, Lorg/apache/tools/ant/IntrospectionHelper;->getNestedElements()Ljava/util/Enumeration;

    move-result-object v4

    .line 307
    :goto_2
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v15

    if-eqz v15, :cond_6

    .line 308
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v8, v15}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_2

    .line 311
    :cond_6
    invoke-virtual {v8}, Ljava/util/Vector;->isEmpty()Z

    move-result v4

    const-string v15, "("

    const-string v0, " | "

    if-eqz v4, :cond_7

    const-string v4, "EMPTY"

    .line 312
    invoke-virtual {v6, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v16, v13

    const/4 v2, 0x0

    goto :goto_5

    .line 314
    :cond_7
    invoke-virtual {v6, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 315
    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v4

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v4, :cond_9

    if-eqz v2, :cond_8

    .line 318
    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_8
    move-object/from16 v16, v13

    .line 320
    invoke-virtual {v8, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v6, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v13, v16

    goto :goto_3

    :cond_9
    move-object/from16 v16, v13

    const-string v2, ")"

    .line 322
    invoke-virtual {v6, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v2, 0x1

    if-gt v4, v2, :cond_a

    const/4 v2, 0x0

    .line 323
    invoke-virtual {v8, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    goto :goto_4

    :cond_a
    const/4 v2, 0x0

    :goto_4
    const-string v4, "*"

    .line 324
    invoke-virtual {v6, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 327
    :cond_b
    :goto_5
    invoke-virtual {v6, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 328
    invoke-virtual {v1, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 330
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4, v11}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 331
    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 332
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/AntStructure;->access$100()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 334
    invoke-virtual {v5}, Lorg/apache/tools/ant/IntrospectionHelper;->getAttributes()Ljava/util/Enumeration;

    move-result-object v3

    .line 335
    :goto_6
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-eqz v6, :cond_1c

    .line 336
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v10, "id"

    .line 337
    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    goto :goto_6

    .line 341
    :cond_c
    invoke-static {}, Lorg/apache/tools/ant/taskdefs/AntStructure;->access$100()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v10, "          "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 343
    invoke-virtual {v5, v6}, Lorg/apache/tools/ant/IntrospectionHelper;->getAttributeType(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 344
    sget-object v10, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$java$lang$Boolean:Ljava/lang/Class;

    if-nez v10, :cond_d

    const-string v10, "java.lang.Boolean"

    invoke-static {v10}, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    sput-object v10, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$java$lang$Boolean:Ljava/lang/Class;

    goto :goto_7

    :cond_d
    sget-object v10, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$java$lang$Boolean:Ljava/lang/Class;

    :goto_7
    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1b

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_e

    goto/16 :goto_f

    .line 347
    :cond_e
    sget-object v10, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$types$Reference:Ljava/lang/Class;

    if-nez v10, :cond_f

    invoke-static {v9}, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    sput-object v10, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$types$Reference:Ljava/lang/Class;

    goto :goto_8

    :cond_f
    sget-object v10, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$types$Reference:Ljava/lang/Class;

    :goto_8
    invoke-virtual {v10, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v10

    if-eqz v10, :cond_10

    const-string v6, "IDREF "

    .line 348
    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_9
    move-object/from16 v18, v0

    move-object/from16 p3, v3

    goto/16 :goto_10

    .line 349
    :cond_10
    sget-object v10, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$types$EnumeratedAttribute:Ljava/lang/Class;

    if-nez v10, :cond_11

    const-string v10, "org.apache.tools.ant.types.EnumeratedAttribute"

    invoke-static {v10}, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    sput-object v10, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$types$EnumeratedAttribute:Ljava/lang/Class;

    goto :goto_a

    :cond_11
    sget-object v10, Lorg/apache/tools/ant/taskdefs/AntStructure;->class$org$apache$tools$ant$types$EnumeratedAttribute:Ljava/lang/Class;

    :goto_a
    invoke-virtual {v10, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v10

    const-string v11, ") "

    const-string v13, "CDATA "

    if-eqz v10, :cond_16

    .line 351
    :try_start_1
    invoke-virtual {v6}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/apache/tools/ant/types/EnumeratedAttribute;

    .line 353
    invoke-virtual {v6}, Lorg/apache/tools/ant/types/EnumeratedAttribute;->getValues()[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_15

    .line 354
    array-length v10, v6

    if-eqz v10, :cond_15

    invoke-static {v6}, Lorg/apache/tools/ant/taskdefs/AntStructure$DTDPrinter;->areNmtokens([Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_12

    goto :goto_c

    .line 359
    :cond_12
    invoke-virtual {v4, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v10, 0x0

    .line 360
    :goto_b
    array-length v2, v6

    if-ge v10, v2, :cond_14

    if-eqz v10, :cond_13

    .line 362
    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 364
    :cond_13
    aget-object v2, v6, v10

    invoke-virtual {v4, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v10, v10, 0x1

    goto :goto_b

    .line 366
    :cond_14
    invoke-virtual {v4, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_9

    .line 357
    :cond_15
    :goto_c
    invoke-virtual {v4, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_1
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_9

    .line 371
    :catch_0
    invoke-virtual {v4, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_9

    .line 369
    :catch_1
    invoke-virtual {v4, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_9

    .line 373
    :cond_16
    invoke-virtual {v6}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    if-eqz v2, :cond_1a

    invoke-virtual {v6}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v10, "java.lang.Enum"

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    :try_start_2
    const-string v2, "values"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    const/4 v10, 0x0

    move-object/from16 p3, v3

    .line 376
    :try_start_3
    move-object v3, v10

    check-cast v3, [Ljava/lang/Class;

    invoke-virtual {v6, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    move-object v3, v10

    check-cast v3, [Ljava/lang/Object;

    invoke-virtual {v2, v10, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Object;

    check-cast v2, [Ljava/lang/Object;

    .line 378
    array-length v3, v2

    if-nez v3, :cond_17

    .line 379
    invoke-virtual {v4, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v18, v0

    goto :goto_10

    :cond_17
    const/16 v3, 0x28

    .line 381
    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 v3, 0x0

    .line 382
    :goto_d
    array-length v10, v2

    if-ge v3, v10, :cond_19

    if-eqz v3, :cond_18

    .line 384
    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_18
    const-string v10, "name"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    move-object/from16 v18, v0

    const/16 v17, 0x0

    .line 386
    :try_start_4
    move-object/from16 v0, v17

    check-cast v0, [Ljava/lang/Class;

    invoke-virtual {v6, v10, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    aget-object v10, v2, v3

    move-object/from16 v19, v2

    move-object/from16 v2, v17

    check-cast v2, [Ljava/lang/Object;

    invoke-virtual {v0, v10, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, v18

    move-object/from16 v2, v19

    goto :goto_d

    :cond_19
    move-object/from16 v18, v0

    .line 389
    invoke-virtual {v4, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_10

    :catch_2
    move-object/from16 v18, v0

    goto :goto_e

    :catch_3
    move-object/from16 v18, v0

    move-object/from16 p3, v3

    .line 392
    :catch_4
    :goto_e
    invoke-virtual {v4, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_10

    :cond_1a
    move-object/from16 v18, v0

    move-object/from16 p3, v3

    .line 395
    invoke-virtual {v4, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_10

    :cond_1b
    :goto_f
    move-object/from16 v18, v0

    move-object/from16 p3, v3

    const-string v0, "%boolean;"

    .line 346
    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_10
    const-string v0, "#IMPLIED"

    .line 397
    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-object/from16 v3, p3

    move-object/from16 v0, v18

    const/4 v2, 0x0

    goto/16 :goto_6

    .line 399
    :cond_1c
    invoke-virtual {v4, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {}, Lorg/apache/tools/ant/taskdefs/AntStructure;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 400
    invoke-virtual {v1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 402
    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v0, :cond_1f

    .line 404
    invoke-virtual {v8, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 405
    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    move-object/from16 v4, v16

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1d

    const-string v6, "%types;"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1d

    .line 408
    invoke-virtual {v5, v3}, Lorg/apache/tools/ant/IntrospectionHelper;->getElementType(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    move-object/from16 v7, p0

    move-object/from16 v9, p2

    invoke-virtual {v7, v1, v9, v3, v6}, Lorg/apache/tools/ant/taskdefs/AntStructure$DTDPrinter;->printElementDecl(Ljava/io/PrintWriter;Lorg/apache/tools/ant/Project;Ljava/lang/String;Ljava/lang/Class;)V

    goto :goto_12

    :cond_1d
    move-object/from16 v7, p0

    move-object/from16 v9, p2

    goto :goto_12

    :cond_1e
    move-object/from16 v7, p0

    move-object/from16 v9, p2

    move-object/from16 v4, v16

    :goto_12
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v16, v4

    goto :goto_11

    :cond_1f
    move-object/from16 v7, p0

    return-void

    :catchall_0
    move-object v7, v0

    return-void
.end method

.method public printHead(Ljava/io/PrintWriter;Lorg/apache/tools/ant/Project;Ljava/util/Hashtable;Ljava/util/Hashtable;)V
    .locals 0

    .line 187
    invoke-virtual {p3}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object p2

    invoke-virtual {p4}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3}, Lorg/apache/tools/ant/taskdefs/AntStructure$DTDPrinter;->printHead(Ljava/io/PrintWriter;Ljava/util/Enumeration;Ljava/util/Enumeration;)V

    return-void
.end method

.method public printTail(Ljava/io/PrintWriter;)V
    .locals 0

    .line 183
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/AntStructure$DTDPrinter;->visited:Ljava/util/Hashtable;

    invoke-virtual {p1}, Ljava/util/Hashtable;->clear()V

    return-void
.end method

.method public printTargetDecl(Ljava/io/PrintWriter;)V
    .locals 2

    const-string v0, "<!ELEMENT target ("

    .line 244
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "%tasks;"

    .line 245
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, " | "

    .line 246
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "%types;"

    .line 247
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, ")*>"

    .line 248
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v0, ""

    .line 249
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "<!ATTLIST target"

    .line 251
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "          id          ID    #IMPLIED"

    .line 252
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "          name        CDATA #REQUIRED"

    .line 253
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "          if          CDATA #IMPLIED"

    .line 254
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "          unless      CDATA #IMPLIED"

    .line 255
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "          depends     CDATA #IMPLIED"

    .line 256
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const-string v1, "          description CDATA #IMPLIED>"

    .line 257
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 258
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
