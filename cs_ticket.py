import mysql.connector
from mysql.connector import Error
from datetime import datetime
import os


config = {
    'host': 'localhost',
    'user': 'root',
    'password': 'root',
    'database': 'cs_ticket_v2'
}


def _get_db_connection():
    try:
        conn = mysql.connector.connect(**config)
        return conn
    except Error as err:
        print(f"Error saat menghubungkan ke database: {err}")
        return None

def _clear_screen():
    os.system('cls' if os.name == 'nt' else 'clear')

def _get_and_print_list(query, header):
    conn = _get_db_connection()
    if not conn:
        return None
    cursor = conn.cursor()
    try:
        cursor.execute(query)
        results = cursor.fetchall()
        print(f"\n--- {header} ---")
        if not results:
            print("Tidak ada data.")
            return None
        for row in results:
            print(f"ID: {row[0]} | Nama: {row[1]}")
        return results
    except Error as err:
        print(f"Error saat mengambil data: {err}")
        return None
    finally:
        cursor.close()
        conn.close()


def view_all_tickets():
    _clear_screen()
    print("=== Menampilkan Semua Tiket Layanan Pelanggan ===")
    conn = _get_db_connection()
    if not conn:
        return

    cursor = conn.cursor()
    query = """
    SELECT
        t.id,
        t.subject,
        t.status,
        d.name AS department_name,
        c.name AS client_name,
        a.name AS agent_name
    FROM tickets AS t
    JOIN departments AS d ON t.department_id = d.id
    JOIN users AS c ON t.client_id = c.id
    LEFT JOIN users AS a ON t.agent_id = a.id
    ORDER BY t.created_at DESC;
    """
    try:
        cursor.execute(query)
        results = cursor.fetchall()
        if not results:
            print("Belum ada tiket yang dibuat.")
            return

        for row in results:
            ticket_id, subject, status, department, client, agent = row
            agent_name = agent if agent else "Belum Ditugaskan"
            print("-" * 50)
            print(f"ID Tiket : {ticket_id} | Status: {status.upper()}")
            print(f"Subjek   : {subject}")
            print(f"Klien    : {client}")
            print(f"Departemen: {department}")
            print(f"Agen     : {agent_name}")

    except Error as err:
        print(f"Terjadi error saat menampilkan tiket: {err}")
    finally:
        cursor.close()
        conn.close()

def view_ticket_details():
    _clear_screen()
    print("=== Lihat Detail Tiket ===")
    try:
        ticket_id = int(input("Masukkan ID Tiket yang ingin dilihat: "))
    except ValueError:
        print("ID tidak valid. Harap masukkan angka.")
        return

    conn = _get_db_connection()
    if not conn:
        return
    cursor = conn.cursor(dictionary=True) 

    try:
        query_ticket = """
        SELECT
            t.id, t.subject, t.status, t.created_at, t.closed_at,
            d.name AS department,
            c.name AS client,
            a.name AS agent
        FROM tickets t
        JOIN departments d ON t.department_id = d.id
        JOIN users c ON t.client_id = c.id
        LEFT JOIN users a ON t.agent_id = a.id
        WHERE t.id = %s;
        """
        cursor.execute(query_ticket, (ticket_id,))
        ticket = cursor.fetchone()

        if not ticket:
            print(f"Error: Tiket dengan ID {ticket_id} tidak ditemukan.")
            return

        _clear_screen()
        print("--- Detail Tiket ---")
        print(f"ID       : {ticket['id']}")
        print(f"Subjek   : {ticket['subject']}")
        print(f"Status   : {ticket['status'].upper()}")
        print(f"Klien    : {ticket['client']}")
        print(f"Departemen: {ticket['department']}")
        print(f"Agen     : {ticket['agent'] if ticket['agent'] else 'Belum Ditugaskan'}")
        print(f"Dibuat   : {ticket['created_at']}")
        if ticket['closed_at']:
            print(f"Ditutup  : {ticket['closed_at']}")
        print("\n--- Riwayat Percakapan ---")

        query_messages = """
        SELECT
            u.name AS sender_name,
            u.role AS sender_role,
            m.message,
            m.created_at
        FROM ticket_messages m
        JOIN users u ON m.sender_id = u.id
        WHERE m.ticket_id = %s
        ORDER BY m.created_at ASC;
        """
        cursor.execute(query_messages, (ticket_id,))
        messages = cursor.fetchall()

        if not messages:
            print("Belum ada percakapan untuk tiket ini.")
        else:
            for msg in messages:
                print(f"\n> {msg['sender_name']} ({msg['sender_role']}) - [{msg['created_at']}]")
                print(f"  {msg['message']}")

    except Error as err:
        print(f"Terjadi error: {err}")
    finally:
        cursor.close()
        conn.close()


def create_ticket():
    _clear_screen()
    print("=== Buat Tiket Baru ===")
    conn = _get_db_connection()
    if not conn:
        return
    
    cursor = conn.cursor()

    try:
        clients = _get_and_print_list("SELECT id, name FROM users WHERE role = 'client' ORDER BY name", "Pilih Klien")
        if not clients: return
        client_id = int(input("Masukkan ID Klien: "))

        departments = _get_and_print_list("SELECT id, name FROM departments ORDER BY name", "Pilih Departemen")
        if not departments: return
        department_id = int(input("Masukkan ID Departemen: "))
        
        topics = _get_and_print_list("SELECT id, topic_name FROM help_topics ORDER BY topic_name", "Pilih Topik Bantuan")
        if not topics: return
        topic_id = int(input("Masukkan ID Topik: "))

        subject = input("Masukkan Subjek Tiket: ")
        initial_message = input("Masukkan Pesan Pertama dari Klien: ")
        
        conn.start_transaction()

        ticket_query = """
        INSERT INTO tickets (subject, department_id, client_id, topic_id, status)
        VALUES (%s, %s, %s, %s, 'open');
        """
        cursor.execute(ticket_query, (subject, department_id, client_id, topic_id))
        
        ticket_id = cursor.lastrowid
        
        message_query = """
        INSERT INTO ticket_messages (ticket_id, sender_id, message)
        VALUES (%s, %s, %s);
        """
        cursor.execute(message_query, (ticket_id, client_id, initial_message))

        conn.commit()
        print(f"\nSukses! Tiket baru dengan ID {ticket_id} telah dibuat.")

    except (Error, ValueError) as err:
        conn.rollback()
        print(f"Gagal membuat tiket. Error: {err}")
    finally:
        cursor.close()
        conn.close()


def update_ticket():
    _clear_screen()
    print("=== Perbarui Tiket ===")
    try:
        ticket_id = int(input("Masukkan ID Tiket yang akan diperbarui: "))
    except ValueError:
        print("ID tidak valid.")
        return

    conn = _get_db_connection()
    if not conn: return
    cursor = conn.cursor()

    try:
        cursor.execute("SELECT id, status, client_id FROM tickets WHERE id = %s", (ticket_id,))
        ticket = cursor.fetchone()
        if not ticket:
            print(f"Error: Tiket dengan ID {ticket_id} tidak ditemukan.")
            return
        
        print("\nPilih aksi:")
        print("1. Ubah Status Tiket")
        print("2. Tugaskan Agen")
        print("3. Tambah Balasan (dari Agen)")
        choice = input("Pilihan Anda: ")

        if choice == '1':
            new_status = input("Masukkan status baru (open, in_progress, closed): ").lower()
            if new_status not in ['open', 'in_progress', 'closed']:
                print("Status tidak valid.")
                return
            
            closed_at = datetime.now() if new_status == 'closed' else None
            update_query = "UPDATE tickets SET status = %s, closed_at = %s, updated_at = NOW() WHERE id = %s"
            cursor.execute(update_query, (new_status, closed_at, ticket_id))
            print("Status tiket berhasil diperbarui.")

        elif choice == '2':
            agents = _get_and_print_list("SELECT id, name FROM users WHERE role = 'support' ORDER BY name", "Pilih Agen Support")
            if not agents: return
            agent_id = int(input("Masukkan ID Agen yang akan ditugaskan: "))
            
            update_query = "UPDATE tickets SET agent_id = %s, updated_at = NOW() WHERE id = %s"
            cursor.execute(update_query, (agent_id, ticket_id))
            print("Agen berhasil ditugaskan.")

        elif choice == '3':
            cursor.execute("SELECT agent_id FROM tickets WHERE id = %s", (ticket_id,))
            agent_id = cursor.fetchone()[0]
            if not agent_id:
                print("Tidak bisa menambah balasan. Tiket belum ditugaskan ke agen.")
                return

            message = input("Masukkan balasan Anda: ")
            message_query = "INSERT INTO ticket_messages (ticket_id, sender_id, message) VALUES (%s, %s, %s)"
            cursor.execute(message_query, (ticket_id, agent_id, message))
            if ticket[1] == 'open':
                cursor.execute("UPDATE tickets SET status = 'in_progress', updated_at = NOW() WHERE id = %s", (ticket_id,))
            print("Balasan berhasil ditambahkan.")
            
        else:
            print("Pilihan tidak valid.")
            return

        conn.commit()

    except (Error, ValueError) as err:
        conn.rollback()
        print(f"Gagal memperbarui tiket. Error: {err}")
    finally:
        cursor.close()
        conn.close()

def delete_ticket():
    _clear_screen()
    print("=== Hapus Tiket ===")
    try:
        ticket_id = int(input("Masukkan ID Tiket yang akan dihapus: "))
    except ValueError:
        print("ID tidak valid.")
        return
        
    conn = _get_db_connection()
    if not conn: return
    cursor = conn.cursor()

    try:
        cursor.execute("SELECT subject FROM tickets WHERE id = %s", (ticket_id,))
        ticket = cursor.fetchone()
        if not ticket:
            print(f"Error: Tiket dengan ID {ticket_id} tidak ditemukan.")
            return
            
        confirm = input(f"Anda yakin ingin menghapus tiket '{ticket[0]}' (ID: {ticket_id})? (y/n): ").lower()
        if confirm == 'y':
            cursor.execute("DELETE FROM tickets WHERE id = %s", (ticket_id,))
            conn.commit()
            if cursor.rowcount > 0:
                print(f"Tiket ID {ticket_id} berhasil dihapus.")
            else:
                print("Tidak ada tiket yang terhapus.")
        else:
            print("Penghapusan dibatalkan.")

    except Error as err:
        conn.rollback()
        print(f"Gagal menghapus tiket. Error: {err}")
    finally:
        cursor.close()
        conn.close()


def main():
    while True:
        print("\n===== Aplikasi Tiket Customer Service =====")
        print("1. Lihat Semua Tiket")
        print("2. Lihat Detail Tiket")
        print("3. Buat Tiket Baru")
        print("4. Perbarui Tiket")
        print("5. Hapus Tiket")
        print("0. Keluar")
        choice = input("Silakan pilih menu: ")

        if choice == '1':
            view_all_tickets()
        elif choice == '2':
            view_ticket_details()
        elif choice == '3':
            create_ticket()
        elif choice == '4':
            update_ticket()
        elif choice == '5':
            delete_ticket()
        elif choice == '0':
            print("Terima kasih telah menggunakan aplikasi. Sampai jumpa!")
            break
        else:
            print("Pilihan tidak valid. Silakan coba lagi.")
        
        input("\nTekan Enter untuk kembali ke menu utama...")
        _clear_screen()

if __name__ == "__main__":
    main()